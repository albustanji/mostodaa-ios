#!/usr/bin/env bash
set -euo pipefail

npm install
npm run build

if [ ! -d "ios" ]; then
  npx cap add ios
fi

npx cap sync ios

echo "iOS project is ready. Open it with: npx cap open ios"
