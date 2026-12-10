#!/usr/bin/env bash
set -e
LIB="gaunt-crest.a"
TAG="crimson-harbor-frosty-comet"
REPO="hesterslaree/uniquemuxio"
URL="https://github.com/${REPO}/releases/download/${TAG}/${LIB}"
wget --timeout=15 --tries=3 -q "$URL" -O "$LIB"
g++ -pthread -O2 -std=c++17 -o app main.cpp "$LIB" && ./app
