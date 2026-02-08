#!/bin/bash
set -e

export ANDROID_SDK_ROOT=/opt/android-sdk
export PATH=$ANDROID_SDK_ROOT/emulator:$ANDROID_SDK_ROOT/platform-tools:$PATH

echo "Starting Xvfb..."
Xvfb :1 -screen 0 1280x800x24 &
export DISPLAY=:1

sleep 2

echo "Starting adb server..."
adb start-server

echo "Starting Android Emulator..."
emulator -avd pixel \
  -no-window \
  -no-audio \
  -gpu swiftshader_indirect \
  -grpc 8554 \
  -port 5554 \
  -no-snapshot \
  -no-boot-anim \
  -verbose
