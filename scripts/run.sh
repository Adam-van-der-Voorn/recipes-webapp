#!/bin/sh -e

project_root=$1
index_file=$2

if [ -z "$project_root" ] || [ -z "$index_file" ]; then
  echo "usage: $0 <project_root> <index_file>"
  exit 1
fi

cd "$project_root"

# check index is present 
stat "$index_file" > /dev/null

address=$(hostname -I |  tr ' ' '\n' | grep 192.168 || echo "127.0.0.1")

node "$index_file" \
 --port 3333 \
 --static-dir client/dist \
 --fb-secrets-file /home/adamv/.secrets/recipiesapp-85118-firebase-adminsdk-3a43h-5a8b539d3a.json \
 --server "$address"