#!/usr/bin/env bash

echo "================================"
echo " AAHIL CLOUD PC - GPU CHECK"
echo "================================"

echo ""
echo "[1] Graphics devices:"

if command -v lspci >/dev/null 2>&1; then
    lspci | grep -Ei 'VGA|3D|Display' || echo "No PCI graphics device found"
else
    echo "lspci is not installed"
fi

echo ""
echo "[2] GPU device files:"

if [ -d /dev/dri ]; then
    ls -l /dev/dri/
else
    echo "No /dev/dri directory found"
fi

echo ""
echo "[3] Graphics renderer:"

if command -v glxinfo >/dev/null 2>&1; then
    glxinfo -B 2>/dev/null | grep -Ei 'vendor|renderer|version'
else
    echo "glxinfo is not installed"
fi

echo ""
echo "================================"
echo " GPU CHECK COMPLETE"
echo "================================"

