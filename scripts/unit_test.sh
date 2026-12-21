#!/bin/sh -e

tests_dir='target/server/dist/__tests__'

# check tests are present 
stat "$tests_dir" > /dev/null

node --test "$tests_dir/*.spec.js"