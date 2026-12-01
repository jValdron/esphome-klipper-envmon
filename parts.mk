# Project-specific build settings, included by the Makefile.
# Owned by this project: `copier update` leaves it alone.
#
# Every scad/*.scad not in NON_PARTS is exported automatically. Examples:
#
#   NON_PARTS += helpers                    # scad/helpers.scad is not a part
#   ASSEMBLIES += scad/exploded.scad        # also evaluate this in `make check`
#   CHECK_IGNORE := libraries/|\.bolts/     # ignore warnings from third-party libs
#
#   # Export one source several ways with -D overrides
#   VARIANTS += plunger_with_disc
#   plunger_with_disc_SRC  := plunger
#   plunger_with_disc_ARGS := -D disc_indent_enabled=true
#
#   # External library, fetched by `make deps` (CI runs it before building)
#   export OPENSCADPATH := $(CURDIR)/.libs$(if $(OPENSCADPATH),:$(OPENSCADPATH))
#   deps: .libs/BOLTS.scad
#   .libs/BOLTS.scad:
#   	...curl + sha256sum -c + tar...

# --- make print / print-steps / print-transfer / print-transparency
# Brother HL-L2320D on brlaser (Brother's own driver shrinks every page ~4 %).
# Transfer paper and transparencies go in the manual feed slot, one at a time.
# This printer silently drops jobs (no output, no error) with MediaType=TRANS or
# Resolution=1200x600dpi: transparencies print as THIN, everything at 600 dpi.
FAB_PRINTER                 := Brother_HL-L2320D
FAB_PRINT_TRANSFER_OPTS     := -o InputSlot=Manual -o MediaType=THICK -o Resolution=600dpi -o brlaserEconomode=False
FAB_PRINT_TRANSPARENCY_OPTS := -o InputSlot=Manual -o MediaType=THIN -o Resolution=600dpi -o brlaserEconomode=False
FAB_PRINT_STEPS_OPTS        := -o InputSlot=Tray1 -o MediaType=PLAIN
