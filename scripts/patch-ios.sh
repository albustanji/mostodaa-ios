#!/usr/bin/env bash
set -euo pipefail

APP_DIR="ios/App/App"
INFO_PLIST="$APP_DIR/Info.plist"
ASSETS_DIR="$APP_DIR/Assets.xcassets/AppIcon.appiconset"

if [ ! -f "$INFO_PLIST" ]; then
  echo "Info.plist not found: $INFO_PLIST"
  exit 1
fi

/usr/libexec/PlistBuddy -c "Add :NSCameraUsageDescription string نحتاج الكاميرا لتصوير فاتورة البيع" "$INFO_PLIST" 2>/dev/null || \
/usr/libexec/PlistBuddy -c "Set :NSCameraUsageDescription نحتاج الكاميرا لتصوير فاتورة البيع" "$INFO_PLIST"
/usr/libexec/PlistBuddy -c "Add :NSPhotoLibraryUsageDescription string نحتاج الصور لاختيار صورة الفاتورة" "$INFO_PLIST" 2>/dev/null || \
/usr/libexec/PlistBuddy -c "Set :NSPhotoLibraryUsageDescription نحتاج الصور لاختيار صورة الفاتورة" "$INFO_PLIST"

mkdir -p "$ASSETS_DIR"
cp assets/app-icon-1024.png "$ASSETS_DIR/app-icon-1024.png"

cat > "$ASSETS_DIR/Contents.json" <<'JSON'
{
  "images": [
    {
      "filename": "app-icon-1024.png",
      "idiom": "universal",
      "platform": "ios",
      "size": "1024x1024"
    }
  ],
  "info": {
    "author": "xcode",
    "version": 1
  }
}
JSON

mkdir -p "$APP_DIR"
cat > "$APP_DIR/PrivacyInfo.xcprivacy" <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>NSPrivacyTracking</key>
    <false/>
    <key>NSPrivacyCollectedDataTypes</key>
    <array/>
    <key>NSPrivacyAccessedAPITypes</key>
    <array/>
    <dict>
        <key>NSPrivacyAccessedAPIType</key>
        <string>NSPrivacyAccessedAPICategoryUserDefaults</string>
        <key>NSPrivacyAccessedAPITypeReasons</key>
        <array>
            <string>CA92.1</string>
        </array>
    </dict>
    </array>
</dict>
</plist>
PLIST

echo "iOS metadata patched."
