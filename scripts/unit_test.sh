#!/bin/sh -e

tests_dir='shared/dist/__test__'

# check tests are present 
stat "$tests_dir" > /dev/null

node --test "$tests_dir/*.spec.js"