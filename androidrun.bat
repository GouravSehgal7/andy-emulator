@echo off
SET IMAGE_NAME=android-emulator

echo ===============================
echo Building Docker image...
echo ===============================
docker build -t %IMAGE_NAME% .

IF ERRORLEVEL 1 (
  echo Docker build failed
  exit /b 1
)

echo ===============================
echo Starting Emulator container...
echo ===============================
docker run -it --rm ^
  --privileged ^
  -p 5554:5554 ^
  -p 5555:5555 ^
  -p 8554:8554 ^
  -v android-avd:/root/.android ^
  %IMAGE_NAME% ^
  /start-emu.sh


@REM docker run -it --rm --privileged -p 5000:5000/udp -p 5555:5555 -p 5554:5554 -v android-avd:/root/.android android-emulator bash
@REM export PATH=$ANDROID_SDK_ROOT/emulator:$ANDROID_SDK_ROOT/platform-tools:$PATH

@REM # headless display

@REM # start emulator
@REM emulator -avd pixel -gpu swiftshader_indirect -no-audio -no-window -port 5554 &

