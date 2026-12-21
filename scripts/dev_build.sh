#!/bin/sh -ex

pnpm --filter recipes-shared build \
 --incremental true \
 --tsBuildInfoFile .cache/tsbuildinfo

# server
pnpm --filter recipes-server build \
 --incremental true \
 --tsBuildInfoFile .cache/tsbuildinfo

# client
pnpm --filter recipes-client build dev
