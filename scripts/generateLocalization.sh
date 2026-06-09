#!/bin/bash

# generate locale keys
fvm dart run easy_localization:generate -f keys -o locale_keys.g.dart --source-dir assets/translations

# generate translations
fvm dart run easy_localization:generate --source-dir assets/translations/