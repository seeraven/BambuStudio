#!/bin/bash
#
# Script executed within the devcontainer to finalize the startup.
#

OUTER_HOME=$1

# Determine current user information
[ -z "$USER" ] && USER=$(whoami)
[ -z "$UID" ] && UID=$(id -u)
[ -z "$GID" ] && GID=$(id -g)

echo
echo "User in devcontainer:    $USER (uid: $UID, gid: $GID)"
echo "Home directory (docker): $HOME"
echo "Home directory (host):   $OUTER_HOME"
echo

echo "Adjust permissions of mounted volumes..."
sudo chown -R $UID:$GID /command_history
sudo chown -R $UID:$GID $HOME/.ccache

echo "Install Additional System Dependencies using the BuildLinux.sh script..."
./BuildLinux.sh -u

if [ ! -d deps/build/destdir/usr ]; then
    echo "Building the dependencies..."
    ./BuildLinux.sh -dfr
else
    echo "Skipping building the dependencies."
fi

# This seems not needed:
# echo "Installing dependencies of BambuStudio into the system..."
# sudo cp -r deps/build/destdir /

echo "All done"

echo
echo "To build BambuStudio, call:"
echo "  ./BuildLinux.sh -s"
echo
echo "To build with debug, call:"
echo "  ./BuildLinux.sh -sb"
echo
