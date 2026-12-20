# Orca 2.5.4 dropped its bundled deps_src/expat and requires find_package(EXPAT 2.10.0).
# Use the wasm-deps expat prefix built by `bash build-deps.sh expat-orca` (2.10.0, the
# version Orca pins, same XML_DTD/XML_GE flags as its deps/EXPAT/EXPAT.cmake). The lib's
# headers install under <prefix>/include/expat, where `#include <expat.h>` resolves.
# Report found so the root CMakeLists doesn't try to build a second expat itself.
set(EXPAT_FOUND TRUE)
set(EXPAT_VERSION "2.10.0")
set(EXPAT_INCLUDE_DIRS "${WASM_DEPS_PREFIX}/include/expat")
set(EXPAT_INCLUDE_DIR "${EXPAT_INCLUDE_DIRS}")
set(EXPAT_LIBRARIES "${WASM_DEPS_PREFIX}/lib/libexpat.a")
