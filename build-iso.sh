#!/bin/bash
# FlakeOS ISO Builder
# Builds the FlakeOS installation ISO image

set -e

echo "🌨️  FlakeOS ISO Builder"
echo "========================"
echo ""

# Check if nix is available
if ! command -v nix &> /dev/null; then
    echo "❌ Nix is not installed. Please install Nix first:"
    echo "   curl -L https://nixos.org/nix/install | sh"
    exit 1
fi

# Check if flakes are enabled
if ! nix --version | grep -q "flakes"; then
    echo "⚠️  Enabling flakes experimentally..."
    export NIX_CONFIG="experimental-features = nix-command flakes"
fi

echo "📦 Building FlakeOS ISO..."
echo "   This may take a while on first build."
echo ""

# Build the ISO
nix build .#packages.x86_64-linux.iso --show-trace

if [ -f result/iso/*.iso ]; then
    ISO_PATH=$(ls result/iso/*.iso)
    ISO_SIZE=$(du -h "$ISO_PATH" | cut -f1)

    echo ""
    echo "✅ ISO built successfully!"
    echo "   Path: $ISO_PATH"
    echo "   Size: $ISO_SIZE"
    echo ""
    echo "🚀 To test in a VM:"
    echo "   qemu-system-x86_64 -enable-kvm -m 4G -cdrom $ISO_PATH"
    echo ""
    echo "💾 To write to USB:"
    echo "   sudo dd if=$ISO_PATH of=/dev/sdX bs=4M status=progress"
else
    echo "❌ ISO build failed. Check the output above for errors."
    exit 1
fi
