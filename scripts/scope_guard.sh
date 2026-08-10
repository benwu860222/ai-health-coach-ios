#!/bin/bash
set -euo pipefail

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repo_dir"

if ! command -v rg >/dev/null 2>&1; then
  echo "AHC-7 scope guard: required tool 'rg' (ripgrep) is not installed or not on PATH." >&2
  exit 127
fi

source_paths=(AIHealthCoach AIHealthCoachTests AIHealthCoachUITests Configurations AIHealthCoach.xcodeproj)

if ! grep -Fxq 'DEFINES_MODULE = YES' Configurations/Base.xcconfig; then
  echo "AHC-7 config guard: app module generation must remain enabled." >&2
  exit 1
fi

if ! grep -Fxq 'ENABLE_TESTABILITY = YES' Configurations/Debug.xcconfig; then
  echo "AHC-7 config guard: Debug must remain testable for XCTest and Xcode GUI testing." >&2
  exit 1
fi

if rg --fixed-strings 'ENABLE_TESTABILITY = YES' Configurations/Release.xcconfig Configurations/Staging.xcconfig; then
  echo "AHC-7 config guard: testability must not be enabled for Staging or Production Release." >&2
  exit 1
fi

forbidden_runtime='import[[:space:]]+(HealthKit|StoreKit|CloudKit|PhotosUI)|NSHealthShareUsageDescription|NSCameraUsageDescription|NSPhotoLibraryUsageDescription|URLSession|https?://|com\.apple\.developer\.healthkit|com\.apple\.developer\.icloud'
if rg --line-number --ignore-case "$forbidden_runtime" "${source_paths[@]}" \
  --glob '*.swift' --glob '*.xcconfig' --glob 'project.pbxproj'; then
  echo "AHC-7 scope guard: forbidden runtime, permission, network, or entitlement reference found." >&2
  exit 1
fi

forbidden_product='subscription|premium|paywall|purchase|restore|coach[[:space:]_-]*chat'
if rg --line-number --ignore-case "$forbidden_product" "${source_paths[@]}"; then
  echo "AHC-7 scope guard: deferred monetization or chat feature reference found." >&2
  exit 1
fi

secret_pattern='(api[_-]?key|client[_-]?secret|private[_-]?key|bearer[[:space:]]+[A-Za-z0-9._-]{12,}|sk-[A-Za-z0-9_-]{12,})'
if rg --line-number --ignore-case "$secret_pattern" . \
  --glob '!.git/**' --glob '!docs/**' --glob '!AGENTS.md' --glob '!*.toml' \
  --glob '!scripts/scope_guard.sh'; then
  echo "AHC-7 scope guard: possible secret found." >&2
  exit 1
fi

echo "AHC-7 scope guard passed."
