#!/bin/bash
# macOS system defaults configuration
# @tw

set -e

echo "Configuring macOS defaults..."

# Dock
defaults write com.apple.dock autohide -bool false
defaults write com.apple.dock mru-spaces -bool false

# Menu Bar
defaults write NSGlobalDomain _HIHideMenuBar -bool false

# Finder
defaults write NSGlobalDomain AppleShowAllExtensions -bool true
defaults write com.apple.finder FXPreferredGroupBy -string "Kind"
defaults write com.apple.finder FXPreferredViewStyle -string "icnv"

/usr/libexec/PlistBuddy -c "Set :StandardViewSettings:IconViewSettings:arrangeBy kind" ~/Library/Preferences/com.apple.finder.plist 2>/dev/null || \
/usr/libexec/PlistBuddy -c "Add :StandardViewSettings:IconViewSettings:arrangeBy string kind" ~/Library/Preferences/com.apple.finder.plist

defaults write com.apple.finder ShowPathbar -bool true
defaults write com.apple.finder ShowStatusBar -bool true

# Screenshots
mkdir -p "$HOME/Pictures/Screenshots"
defaults write com.apple.screencapture location "$HOME/Pictures/Screenshots"
defaults write com.apple.screencapture show-thumbnail -bool false

# System
defaults write NSGlobalDomain AppleICUForce24HourTime -bool true
defaults write NSGlobalDomain AppleInterfaceStyle -string "Dark"
defaults write NSGlobalDomain KeyRepeat -int 2
defaults write NSGlobalDomain InitialKeyRepeat -int 15
defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool false

# Wallpaper
WALLPAPER_PATH="$HOME/Pictures/Wallpapers/1-nord.png"
if [[ -f "$WALLPAPER_PATH" ]]; then
  osascript -e "tell application \"System Events\" to set picture of every desktop to \"$WALLPAPER_PATH\""
fi

# Apply changes
echo "Restarting Dock and Finder to apply changes..."
killall Dock
killall Finder

echo "macOS defaults applied successfully!"

