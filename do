#!/bin/sh

set -e 

cd "$(dirname "$0")"
PROJECT_ROOT=$(pwd)

case "$1" in
    dev)
        "$PROJECT_ROOT/node_modules/.bin/nodemon" --config "$PROJECT_ROOT/nodemon.json"
        ;;
    production_build)
        "$PROJECT_ROOT/scripts/prod_build.sh" "$PROJECT_ROOT"
        ;;
    test)
        "$PROJECT_ROOT/scripts/unit_test.sh" "$PROJECT_ROOT" "$2" "$3"
        ;;
    *)
        echo "Usage: $0 {dev|production_build|test}"
        exit 1
        ;;
esac