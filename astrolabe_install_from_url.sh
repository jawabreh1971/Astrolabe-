#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

# Usage:
#   bash astrolabe_install_from_url.sh https://HOST/astrolabe_full_release_v1.zip

URL="${1:-}"
if [[ -z "$URL" ]]; then
  echo "Usage: bash $0 <URL-to-astrolabe-full-release-zip>"
  exit 1
fi

ROOT="$HOME/Astrolabe"
mkdir -p "$ROOT"/{releases,work,data,logs,bin,backups,_tmp}

pkg update -y >/dev/null || true
pkg install -y python unzip openssl-tool coreutils curl >/dev/null

DST="$ROOT/releases/astrolabe_full_release_v1.zip"
echo "==> Downloading release zip..."
curl -fsSL "$URL" -o "$DST"

echo "==> Installing Ops commands..."
TMP="$ROOT/_tmp/install_$$"
mkdir -p "$TMP"
unzip -q -o "$DST" -d "$TMP"
bash "$TMP/astrolabe_ops_install.sh"
source "$HOME/.bashrc" 2>/dev/null || true

echo "==> Importing release into a versioned run..."
astrolabe-import "$DST"

echo "READY ✅"
echo "Run: astrolabe-api"
echo "Try: astrolabe-cli --help"
