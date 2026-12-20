#!/bin/sh -ex

project_root=$1

cd "$project_root"

# shared
node_modules/.bin/tsc --project shared/tsconfig.json \
 --incremental true \
 --tsBuildInfoFile .cache/tsbuildinfo

# server
node_modules/.bin/tsc --project server/tsconfig.json \
 --incremental true \
 --tsBuildInfoFile .cache/tsbuildinfo

# client
scripts/bundle.ts ./client dev
