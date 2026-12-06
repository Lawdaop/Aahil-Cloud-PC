
#!/usr/bin/env bash

echo "================================"
echo "     AAHIL GAMING BENCHMARK"
echo "================================"

echo ""
echo "[CPU]"
lscpu | grep -E 'Architecture|CPU\(s\)|Model name|Virtualization'

echo ""
echo "[RAM]"
free -h

echo ""
echo "[STORAGE]"
df -h /

echo ""
echo "[GPU]"
if command -v lspci >/dev/null 2>&1; then
    lspci | grep -Ei 'VGA|3D|Display' || echo "No GPU detected"
else
    echo "lspci unavailable"
fi

echo ""
echo "[GRAPHICS DEVICES]"
ls -la /dev/dri 2>/dev/null || echo "No graphics device"

echo ""
echo "[KVM]"
[ -e /dev/kvm ] && echo "KVM detected" || echo "KVM unavailable"

echo ""
echo "Benchmark diagnostics completed."
echo "No FPS measurement performed."
