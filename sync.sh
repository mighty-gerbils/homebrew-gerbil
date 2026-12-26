#!/bin/sh
# Copy the change without gambit-patches/ from a checkout of its branch.
git -C "$1" diff -U2 1bd0121505ad5c014f42ac9d0e1e4f0cb94144c6 HEAD -- . ':!gambit-patches' > "$(dirname "$0")/raw.patch"
