#!/bin/bash

# run Build Runner
dart run build_runner build --delete-conflicting-outputs

# start watching
# dart run build_runner watch