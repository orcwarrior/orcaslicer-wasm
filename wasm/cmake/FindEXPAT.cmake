# Orca 2.5.4 dropped its bundled deps_src/expat and requires find_package(EXPAT
# 2.10.0 REQUIRED) (root CMakeLists.txt:903; no EXPAT:: targets are referenced —
# libslic3r links ${EXPAT_LIBRARIES} and uses ${EXPAT_INCLUDE_DIRS}).
# Use the wasm-deps expat prefix built by `bash build-deps.sh expat-orca`
# (2.10.0, the version Orca pins, same XML_DTD/XML_GE flags as its
# deps/EXPAT/EXPAT.cmake), installed under its own <prefix>/orca-expat so it
# cannot clobber preflight's 2.6.4 libexpat.a. The release tarball installs
# headers flat, so `#include <expat.h>` resolves against orca-expat/include.
# Report found so the root CMakeLists doesn't try to build a second expat
# itself.
set(EXPAT_FOUND TRUE)
set(EXPAT_VERSION "2.10.0")
set(EXPAT_INCLUDE_DIRS "${WASM_DEPS_PREFIX}/orca-expat/include")
set(EXPAT_INCLUDE_DIR "${EXPAT_INCLUDE_DIRS}")
set(EXPAT_LIBRARIES "${WASM_DEPS_PREFIX}/orca-expat/lib/libexpat.a")
