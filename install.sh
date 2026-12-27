#!/bin/sh
# Installs or updates Newt for the current user. No root needed.
#   curl -fsSL https://raw.githubusercontent.com/Fungusware/Newt/main/install.sh | sh
set -eu

main() {
    from="${NEWT_URL:-https://github.com/Fungusware/Newt/releases/latest/download}"
    case "$(uname -s) $(uname -m)" in
        "Linux x86_64") arch=x64 ;;
        "Linux aarch64" | "Linux arm64") arch=arm64 ;;
        *) fail "Newt runs on 64-bit Linux (Intel/AMD or ARM), not $(uname -s) $(uname -m)." ;;
    esac
    [ "$(id -u)" != 0 ] || fail "Run this as your normal user, without sudo."

    file="newt-linux-$arch.tar.gz"
    temp="$(mktemp -d)"
    trap 'rm -rf "$temp"' EXIT
    echo "Downloading Newt..."
    get "$file"
    get SHA256SUMS
    (cd "$temp" && grep " $file\$" SHA256SUMS | sha256sum -c - >/dev/null) || fail "The download is damaged (checksum mismatch). Nothing was installed."

    mkdir "$temp/newt"
    tar -xzf "$temp/$file" -C "$temp/newt"
    sh "$temp/newt/install.sh"
}

get() {
    if command -v curl >/dev/null 2>&1; then curl -fsSL --retry 2 -o "$temp/$1" "$from/$1"
    elif command -v wget >/dev/null 2>&1; then wget -q -O "$temp/$1" "$from/$1"
    else fail "Install curl or wget first."
    fi || fail "Could not download $1 from $from"
}

fail() {
    echo "$1" >&2
    exit 1
}

main
