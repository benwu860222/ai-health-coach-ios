#!/bin/bash
set -euo pipefail

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repo_dir"

source_paths=(AIHealthCoach AIHealthCoachTests AIHealthCoachUITests Configurations AIHealthCoach.xcodeproj)

forbidden_runtime='import[[:space:]]+(HealthKit|StoreKit|CloudKit|PhotosUI|AVFoundation|UserNotifications|ActivityKit|AuthenticationServices|AdSupport|AppTrackingTransparency)|NSHealthShareUsageDescription|NSCameraUsageDescription|NSPhotoLibraryUsageDescription|NSUserTrackingUsageDescription|URLSession|NWPathMonitor|PHPicker|UIImagePickerController|https?://|com\.apple\.developer\.healthkit|com\.apple\.developer\.icloud'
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
