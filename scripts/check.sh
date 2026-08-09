#!/bin/bash
set -euo pipefail

project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
derived_data="${TMPDIR:-/tmp}/ai-health-coach-derived-data"

cd "$project_dir"
bash ./scripts/scope_guard.sh

xcodebuild \
  -project AIHealthCoach.xcodeproj \
  -scheme AIHealthCoach \
  -configuration Release \
  -destination 'platform=iOS Simulator,name=iPhone 16 Pro,OS=18.5' \
  -derivedDataPath "$derived_data" \
  CODE_SIGNING_ALLOWED=NO \
  ENABLE_TESTABILITY=YES \
  clean test

xcodebuild \
  -project AIHealthCoach.xcodeproj \
  -scheme AIHealthCoach \
  -configuration Debug \
  -destination 'platform=iOS Simulator,name=iPhone 16 Pro,OS=18.5' \
  -derivedDataPath "$derived_data" \
  CODE_SIGNING_ALLOWED=NO \
  clean test
