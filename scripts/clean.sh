#!/bin/bash

set -e

project_root=$1

cd "$project_root"

marker=package.json

function check_marker() {
  cat "$marker" | grep '"name": "recipes"' > /dev/null
}

echo "-- clean --"
# double check that we are removing what we think we are
if ! check_marker; then
    echo "marker ($marker) not found or is incorrect."
    echo "this indicates that we my be rm-r'ing the wrong thing!"
    echo "aborting."
    exit 1
fi 

set -x

# disable rule to try stop rm -r /
rm -rf \
 target \
 node_modules \
 server/node_modules \
 client/node_modules \
 shared/node_modules \
 server/dist \
 'client/dist/static/js/*.bundle.js' \
 shared/dist \
 .cache

echo "done!"
