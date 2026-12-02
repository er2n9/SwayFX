#!/bin/sh
UPDATES=$(dnf check-update -q 2>/dev/null | grep -E '^[a-zA-Z0-9]' | wc -l)
echo "Pkg: $UPDATES"
