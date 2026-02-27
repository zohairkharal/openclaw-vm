#!/bin/bash
#
# Build script for OpenClawVM DMG installer
#

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
APP_NAME="OpenClawVM"
APP_VERSION="1.0.0"
BUILD_DIR="$SCRIPT_DIR/build"
DMG_NAME="${APP_NAME}-${APP_VERSION}.dmg"

echo "========================================"
echo "  Building OpenClawVM Installer"
echo "========================================"
echo ""

# Clean previous build
rm -rf "$BUILD_DIR"
mkdir -p "$BUILD_DIR"

# Copy app bundle
echo "📦 Copying app bundle..."
cp -R "$SCRIPT_DIR/${APP_NAME}.app" "$BUILD_DIR/"

# Create Applications symlink
echo "🔗 Creating Applications symlink..."
ln -s /Applications "$BUILD_DIR/Applications"

# Copy README
cp "$SCRIPT_DIR/README.md" "$BUILD_DIR/"

# Sign the app (optional, for distribution)
if command -v codesign &> /dev/null; then
    echo "✍️  Signing app..."
    codesign --force --deep --sign - "$BUILD_DIR/${APP_NAME}.app" 2>/dev/null || true
fi

# Create DMG
echo "💿 Creating DMG..."

# Calculate size
SIZE=$(du -sh "$BUILD_DIR" | cut -f1)
echo "   Build size: $SIZE"

# Create temporary DMG
hdiutil create \
    -srcfolder "$BUILD_DIR" \
    -volname "$APP_NAME" \
    -fs HFS+ \
    -fsargs "-c c=64,a=16,e=16" \
    -format UDRW \
    -size 100m \
    "$SCRIPT_DIR/$DMG_NAME.temp"

# Mount DMG
MOUNT_DIR="/Volumes/$APP_NAME"
hdiutil attach "$SCRIPT_DIR/$DMG_NAME.temp" -mountpoint "$MOUNT_DIR"

# Set DMG background and layout (optional)
echo "🎨 Setting DMG style..."

# Create .DS_Store for custom layout
osascript << EOF
    tell application "Finder"
        tell disk "$APP_NAME"
            open
            set current view of container window to icon view
            set toolbar visible of container window to false
            set statusbar visible of container window to false
            set the bounds of container window to {400, 100, 885, 430}
            set theViewOptions to the icon view options of container window
            set arrangement of theViewOptions to not arranged
            set icon size of theViewOptions to 72
            set position of item "${APP_NAME}.app" of container window to {100, 150}
            set position of item "Applications" of container window to {375, 150}
            close
        end tell
    end tell
EOF

# Unmount
hdiutil detach "$MOUNT_DIR" -quiet

# Convert to compressed DMG
echo "🗜️  Compressing DMG..."
hdiutil convert \
    "$SCRIPT_DIR/$DMG_NAME.temp" \
    -format UDZO \
    -o "$SCRIPT_DIR/$DMG_NAME"

# Clean up
rm "$SCRIPT_DIR/$DMG_NAME.temp"
rm -rf "$BUILD_DIR"

# Notarize (optional, requires Apple Developer account)
# xcrun altool --notarize-app --primary-bundle-id "com.zohairkharal.openclawvm" --username "..." --password "..." --file "$SCRIPT_DIR/$DMG_NAME"

echo ""
echo "========================================"
echo "  Build Complete!"
echo "========================================"
echo ""
echo "Output: $SCRIPT_DIR/$DMG_NAME"
echo "Size: $(du -h "$SCRIPT_DIR/$DMG_NAME" | cut -f1)"
echo ""
echo "To test:"
echo "  1. Double-click $DMG_NAME"
echo "  2. Drag OpenClawVM to Applications"
echo "  3. Launch from Applications folder"
echo ""
