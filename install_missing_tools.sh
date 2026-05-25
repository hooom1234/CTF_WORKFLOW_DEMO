#!/bin/bash
# ============================================================
# Install missing CTF tools (requires sudo)
# Run: bash ~/Cheat_docs/install_missing_tools.sh
# ============================================================
set -e
echo "🔧 Installing missing apt packages..."
sudo apt-get update -qq
sudo apt-get install -y \
  gdb gdb-multiarch \
  foremost \
  ffmpeg \
  strace ltrace \
  jq \
  apktool \
  upx-ucl \
  qrencode \
  dnsutils \
  sagemath \
  binwalk \
  steghide \
  exiftool \
  volatility \
  testdisk \
  wireshark \
  tshark \
  sqlmap \
  john \
  hashcat \
  nmap \
  2>/dev/null || true

echo ""
echo "🐍 Installing missing Python packages..."
pip install --quiet \
  pwntools \
  pycryptodome \
  z3-solver \
  gmpy2 \
  hashpumpy \
  ropper \
  ROPgadget \
  volatility3 \
  oletools \
  unicorn \
  lief \
  flask-unsign \
  2>/dev/null || true

echo ""
echo "✅ Final verification:"
bash /home/tawan/Cheat_docs/References/ctf-skills/scripts/install_ctf_tools.sh --verify 2>&1 | grep -E "Found:|Missing:" | head -5
echo ""
echo "🎉 Done! You're ready to CTF."
