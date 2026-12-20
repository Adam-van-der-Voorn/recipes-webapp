#!/bin/bash

set -e

project_root=$1

cd "$project_root"

scripts/clean.sh .

mkdir -p target

pnpm install --frozen-lockfile

echo ""
echo "-- shared build --"
node_modules/.bin/tsc --project shared/tsconfig.json

echo ""
echo "-- backend build --"
node_modules/.bin/tsc --project server/tsconfig.json
pnpm --filter recipes-server deploy --prod "target/server"

echo ""
echo "-- frontend build --"
./scripts/bundle.ts ./client
cp -r client/dist target/dist

echo ""
echo "-- unit test --"
"$project_root/scripts/unit_test.sh" "$project_root"

echo ""
echo "done!"
