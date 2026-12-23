#!/bin/bash
# Reruns whenever this script changes.
# Values captured from the current machine (see https://macos-defaults.com/).
# Keys that were not set (macOS default) are intentionally omitted.
set -euo pipefail

# Dock
defaults write com.apple.dock orientation -string "bottom"
defaults write com.apple.dock tilesize -int 36
defaults write com.apple.dock autohide -bool false
defaults write com.apple.dock show-recents -bool false
defaults write com.apple.dock mineffect -string "genie"

# Screenshots
defaults write com.apple.screencapture location -string "$HOME/Documents"

# Finder
defaults write NSGlobalDomain AppleShowAllExtensions -bool true
defaults write com.apple.finder AppleShowAllFiles -bool true
defaults write com.apple.finder ShowPathbar -bool true
defaults write com.apple.finder ShowStatusBar -bool true
defaults write com.apple.finder FXPreferredViewStyle -string "Nlsv"
defaults write com.apple.finder FinderSpawnTab -bool true
defaults write com.apple.finder FXDefaultSearchScope -string "SCcf"
defaults write com.apple.finder FXRemoveOldTrashItems -bool true
defaults write NSGlobalDomain NSDocumentSaveNewDocumentsToCloud -bool false

# Desktop
defaults write com.apple.finder ShowHardDrivesOnDesktop -bool false
defaults write com.apple.finder ShowExternalHardDrivesOnDesktop -bool true
defaults write com.apple.finder ShowRemovableMediaOnDesktop -bool true
defaults write com.apple.finder ShowMountedServersOnDesktop -bool false

# Menu bar
defaults write com.apple.menuextra.clock FlashDateSeparators -bool false

# Mouse
defaults write NSGlobalDomain com.apple.mouse.linear -bool false
defaults write NSGlobalDomain com.apple.mouse.scaling -float 2

# Trackpad
defaults write com.apple.AppleMultitouchTrackpad FirstClickThreshold -int 0
defaults write com.apple.AppleMultitouchTrackpad DragLock -bool false
defaults write com.apple.AppleMultitouchTrackpad Dragging -bool false
defaults write com.apple.AppleMultitouchTrackpad TrackpadThreeFingerDrag -bool false

# Keyboard
defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool true
defaults write com.apple.HIToolbox AppleFnUsageType -int 0
defaults write NSGlobalDomain com.apple.keyboard.fnState -bool true
defaults write NSGlobalDomain AppleKeyboardUIMode -int 2
defaults write NSGlobalDomain NSAutomaticPeriodSubstitutionEnabled -bool true

# Mission Control
defaults write com.apple.dock expose-group-apps -bool false
defaults write NSGlobalDomain AppleSpacesSwitchOnActivate -bool true
defaults write com.apple.spaces spans-displays -bool false

# Apps
defaults write com.apple.ActivityMonitor IconType -int 0
defaults write com.apple.helpviewer DevMode -bool false

# Restart affected apps so changes take effect
killall Dock 2>/dev/null || true
killall Finder 2>/dev/null || true
killall SystemUIServer 2>/dev/null || true
