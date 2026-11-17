#! /bin/bash

# Modified from ctfd2pages, Copyright 2022 SIGPwny, Copyright 2022 Google LLC.
# Licensed under the Apache License, Version 2.0. See LICENSE and NOTICE.

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" >/dev/null 2>&1 && pwd)"
source "$DIR"/../lib.sh

require_env RCTF_URL

do_stage commit_simple 'Initial commit: Add scraped site'
