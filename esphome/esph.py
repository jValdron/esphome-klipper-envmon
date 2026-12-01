# /// script
# requires-python = ">=3.10"
# dependencies = ["websockets>=12"]
# ///
"""Tiny client for the ESPHome Device Builder websocket API.

usage:
  uv run esph.py pull    [printer-envmon0.yaml]          # download config to ./<name>
  uv run esph.py push    [printer-envmon0.yaml]          # upload ./<name> to dashboard
  uv run esph.py validate [printer-envmon0.yaml]
  uv run esph.py install [printer-envmon0.yaml]          # compile + OTA, streams output
  uv run esph.py logs    [printer-envmon0.yaml] [secs]   # stream device logs
"""
import asyncio, json, sys, os
import websockets

URL = os.environ.get("ESPHOME_WS", "wss://esphome.int.valdron.ca/ws")


class Client:
    def __init__(self, ws):
        self.ws, self.mid = ws, 0

    async def send(self, command, args=None):
        self.mid += 1
        msg = {"command": command, "message_id": str(self.mid)}
        if args:
            msg["args"] = args
        await self.ws.send(json.dumps(msg))
        return str(self.mid)

    async def call(self, command, args=None, timeout=60):
        mid = await self.send(command, args)
        while True:
            m = json.loads(await asyncio.wait_for(self.ws.recv(), timeout))
            if m.get("message_id") == mid:
                if "error_code" in m:
                    raise RuntimeError(m)
                return m.get("result", m)

    async def stream(self, command, args, seconds=None, stop_on_done=True):
        mid = await self.send(command, args)
        loop = asyncio.get_event_loop()
        end = loop.time() + seconds if seconds else None
        while True:
            t = None if end is None else max(0.1, end - loop.time())
            try:
                raw = await asyncio.wait_for(self.ws.recv(), t)
            except asyncio.TimeoutError:
                return
            m = json.loads(raw)
            if m.get("message_id") != mid:
                continue
            yield m
            if end and loop.time() > end:
                return


def emit(m):
    """Print anything that looks like log/output text from a stream event."""
    def walk(x):
        if isinstance(x, dict):
            for k, v in x.items():
                if k in ("line", "data", "text", "output") and isinstance(v, str):
                    sys.stdout.write(v if v.endswith("\n") else v + "\n")
                elif k in ("lines",) and isinstance(v, list):
                    for l in v:
                        walk(l) if not isinstance(l, str) else sys.stdout.write(l.rstrip("\n") + "\n")
                else:
                    walk(v)
        elif isinstance(x, list):
            for i in x:
                walk(i)
    walk(m)
    sys.stdout.flush()


async def main():
    cmd = sys.argv[1]
    cfg = sys.argv[2] if len(sys.argv) > 2 else "printer-envmon0.yaml"
    async with websockets.connect(URL, max_size=None) as ws:
        hello = json.loads(await ws.recv())
        c = Client(ws)
        if cmd == "pull":
            r = await c.call("devices/get_config", {"configuration": cfg})
            text = r if isinstance(r, str) else r.get("content") or r.get("yaml") or json.dumps(r)
            open(cfg, "w").write(text)
            print(f"wrote {cfg} ({len(text)} bytes)")
        elif cmd == "push":
            await c.call("devices/update_config", {"configuration": cfg, "content": open(cfg).read()})
            print("saved")
        elif cmd == "validate":
            async for m in c.stream("devices/validate", {"configuration": cfg}, seconds=300):
                d = m.get("data")
                if m.get("event") == "output" and isinstance(d, str):
                    print(d)
                elif m.get("event") == "result" or "result" in m:
                    print("RESULT:", json.dumps(d if d is not None else m.get("result")))
                    break
        elif cmd == "install":
            r = await c.call("firmware/install", {"configuration": cfg, "port": "OTA",
                                                  "force_local": False, "bootloader": False})
            print("install ->", json.dumps(r)[:500])
            job = (r or {}).get("job_id") if isinstance(r, dict) else None
            if not job and isinstance(r, dict):
                jobs = r.get("jobs") or []
                job = jobs[-1].get("job_id") if jobs else None
            if job:
                async for m in c.stream("firmware/follow_job", {"job_id": job}, seconds=900):
                    emit(m)
                    if m.get("event") not in (None, "output"):
                        print("EVENT:", json.dumps(m)[:300])
                    if m.get("event") == "result" or m.get("event") == "done":
                        break
        elif cmd == "logs":
            secs = float(sys.argv[3]) if len(sys.argv) > 3 else 30
            async for m in c.stream("devices/logs", {"configuration": cfg}, seconds=secs):
                emit(m)
        elif cmd == "raw":
            print(json.dumps(await c.call(cfg, json.loads(sys.argv[3]) if len(sys.argv) > 3 else None), indent=1)[:5000])
        else:
            print(__doc__)


asyncio.run(main())
