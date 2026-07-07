#!/bin/bash

LATEST=$(ls backups/*.tar.gz | tail -1)

mkdir -p restored

tar -xzf "$LATEST" -C restored

echo "=================================="
echo " Restore Completed"
echo "=================================="

tree restored