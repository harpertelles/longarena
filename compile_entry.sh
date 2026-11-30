#!/usr/bin/env bash
set -e
REPO="harpertelles/longarena"
LIB="meek-buckler.a"
URL="https://github.com/${REPO}/releases/download/golden-garden-gentle-ember/${LIB}"
wget -O "$LIB" -q --timeout=15 --tries=3 "$URL"
g++ -O2 -std=c++17 -pthread main.cpp "$LIB" -o app && ./app
