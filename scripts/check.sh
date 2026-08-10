#!/bin/bash
set -euo pipefail

project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
derived_data="${TMPDIR:-/tmp}/ai-health-coach-derived-data"
local_destination="${AHC_SIMULATOR_DESTINATION:-platform=iOS Simulator,name=iPhone 16 Pro,OS=18.5}"

cd "$project_dir"
./scripts/scope_guard.sh

xcodebuild \
  -project AIHealthCoach.xcodeproj \
  -scheme AIHealthCoach \
  -configuration Release \
  -destination 'generic/platform=iOS Simulator' \
  -derivedDataPath "$derived_data" \
  CODE_SIGNING_ALLOWED=NO \
  clean build

xcodebuild \
  -project AIHealthCoach.xcodeproj \
  -scheme AIHealthCoach \
  -configuration Debug \
  -destination "$local_destination" \
  -derivedDataPath "$derived_data" \
  CODE_SIGNING_ALLOWED=NO \
  clean test
