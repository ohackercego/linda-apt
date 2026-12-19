#!/bin/sh
# Instala o Linda detectando a distro automaticamente.
# Uso: curl -fsSL <url>/install.sh | sudo sh
set -eu

REPO="https://raw.githubusercontent.com/ohackercego/linda-apt/main/apt-repo"

if [ ! -f /etc/os-release ]; then
  echo "ERRO: /etc/os-release nao encontrado" >&2
  exit 1
fi
. /etc/os-release

ID="${ID:-}"
VERSION_ID="${VERSION_ID:-}"
case "$ID" in
  ubuntu|linuxmint|pop)
    case "$VERSION_ID" in
      24.04|21.3|22.*) SUITE=noble ;;
      26.04) SUITE=resolute ;;
      22.04) SUITE=jammy ;;
      *) SUITE=resolute ;;
    esac
    ;;
  debian|kali)
    if [ "$ID" = kali ]; then
      SUITE=kali
    elif [ "$VERSION_ID" = 12 ]; then
      SUITE=bookworm
    else
      SUITE=stable
    fi
    ;;
  *) echo "ERRO: distro nao suportada: $ID $VERSION_ID" >&2; exit 1 ;;
esac

echo "Distro: $ID $VERSION_ID -> suite: $SUITE"
echo "deb [trusted=yes] $REPO $SUITE main" > /etc/apt/sources.list.d/linda.list
apt-get update -qq
apt-get install -y --no-install-recommends linda
echo "Pronto. Rode: linda --help"
