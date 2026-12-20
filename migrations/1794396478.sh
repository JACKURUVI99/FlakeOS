echo "Install CMake for building FlakeOS-style apps"

# The flakeos-app agent skill now builds apps with CMake, Qt 6's own build
# system, as Folio does, rather than qmake6.
flakeos-pkg-add cmake
