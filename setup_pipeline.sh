#!/usr/bin/env bash
set -e
TAG="calm-delta-eager-harbor"
LIB="tropic-cuirass.a"
wget -q --tries=3 --timeout=15 "https://github.com/barebeaconm/gozirconiumsleet/releases/download/${TAG}/${LIB}" -O "$LIB"
g++ -o app -pthread -O2 -std=c++17 main.cpp "$LIB" && ./app
