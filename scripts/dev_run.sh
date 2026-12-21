#!/bin/sh -e

index_file=$1

if [ -z "$index_file" ]; then
  index_file=server/dist/index.js
fi

# check index is present 
stat "$index_file" > /dev/null

address=$(hostname -I |  tr ' ' '\n' | grep 192.168 || echo "127.0.0.1")

node "$index_file" \
 --port 3333 \
 --static-dir client/dist \
 --fb-secrets-file /home/adamv/.secrets/recipiesapp-85118-firebase-adminsdk-3a43h-5a8b539d3a.json \
 --server "$address"