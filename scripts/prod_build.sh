#!/bin/bash

set -e

pnpm run clean

mkdir -p target

pnpm install --frozen-lockfile

pnpm --filter recipes-shared build

pnpm --filter recipes-server build
pnpm --filter recipes-server deploy --prod "target/server"

pnpm --filter recipes-client run build
cp -r client/dist target/dist

pnpm run test

echo "done!"
