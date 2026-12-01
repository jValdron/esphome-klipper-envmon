# Build the printable STLs in models/ from the OpenSCAD sources in scad/.
#
# Managed by the copier-scad template: `copier update` overwrites this file.
# The build rules live in tools/scad.mk; put project settings in parts.mk.
#
#   make              re-export any STL whose sources changed
#   make -B           re-export every STL
#   make check        build every part and evaluate the assemblies; fail on any warning
#   make verify       rebuild every STL and fail if its geometry differs from the committed one
#   make 3mf          refresh the meshes in models/*.3mf slicer projects from the STLs
#   make deps         fetch external libraries (hook: add prerequisites in parts.mk)
#   make list         print the parts, variants and assemblies
#   make clean        remove generated STLs and build/

include tools/scad.mk
