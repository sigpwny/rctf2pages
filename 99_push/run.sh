#! /bin/bash

# Modified from ctfd2pages, Copyright 2022 SIGPwny, Copyright 2022 Google LLC.
# Licensed under the Apache License, Version 2.0. See LICENSE and NOTICE.

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" >/dev/null 2>&1 && pwd)"
source "$DIR"/../lib.sh

verify_env
require_env GITHUB_REMOTE

set -ex
git -C "$PAGES_REPO" remote get-url origin >/dev/null 2>&1 ||
  git -C "$PAGES_REPO" remote add origin "$GITHUB_REMOTE"
git -C "$PAGES_REPO" push -u origin main
