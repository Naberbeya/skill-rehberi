#!/bin/bash
set -e
DIR="$(cd "$(dirname "$0")" && pwd)"
APP="${1:-$HOME/Applications/Skill Rehberi.app}"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
cp "$DIR/index.html" "$APP/Contents/Resources/index.html"
cat > "$APP/Contents/Info.plist" <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>CFBundleName</key><string>Skill Rehberi</string>
<key>CFBundleDisplayName</key><string>Skill Rehberi</string>
<key>CFBundleExecutable</key><string>SkillRehberi</string>
<key>CFBundleIdentifier</key><string>com.naberbeya.skillrehberi</string>
<key>CFBundlePackageType</key><string>APPL</string>
<key>CFBundleVersion</key><string>2.0</string>
<key>LSMinimumSystemVersion</key><string>13.0</string>
</dict></plist>
PLIST
cat > "$APP/Contents/MacOS/SkillRehberi" <<'SH'
#!/bin/bash
open "$(dirname "$0")/../Resources/index.html"
SH
chmod +x "$APP/Contents/MacOS/SkillRehberi"
codesign --force --sign - "$APP" 2>/dev/null || true
echo "Kuruldu: $APP"
