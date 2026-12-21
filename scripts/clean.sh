#!/bin/bash

set -e

marker=package.json

function check_marker() {
  cat "$marker" | grep '"name": "recipes"' > /dev/null
}

# double check that we are removing what we think we are
if ! check_marker; then
    echo "marker ($marker) not found or is incorrect."
    echo "this indicates that we my be rm-r'ing the wrong thing!"
    echo "aborting."
    exit 1
fi 

set -x

rm -rf \
 target \
 node_modules \
 server/node_modules \
 server/dist \
 server/.cache \
 client/node_modules \
 'client/dist/static/js/*.bundle.js' \
 shared/node_modules \
 shared/dist \
 shared/.cache