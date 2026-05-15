#!/bin/bash
set -e
trap 'echo "ERROR: install failed at line $LINENO"' ERR

URL="https://silverhosting.org/servers/servercod2linux.zip"

echo "Downloading server zip..."
curl -L --fail --progress-bar -o /tmp/cod2server.zip "$URL"

echo "Extracting..."
unzip /tmp/cod2server.zip -d /tmp/cod2extract
rm /tmp/cod2server.zip

echo "Moving iwds..."
mkdir -p /home/container/main
mv /tmp/cod2extract/main/*.iwd /home/container/main/
rm -rf /tmp/cod2extract

chmod -R 700 /home/container/main
ls -lh /home/container/main

echo "Done!"

