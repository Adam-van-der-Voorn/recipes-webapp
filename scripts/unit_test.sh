#!/bin/sh -e

project_root=$1
tests_dir='target/server/dist/__tests__'

if [ -z "$project_root" ]; then
  echo "usage: $0 <project_root>"
  exit 1
fi

cd "$project_root"

# check tests are present 
stat "$tests_dir" > /dev/null

node --test "$tests_dir/*.spec.js"