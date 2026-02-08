FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    curl wget unzip git ca-certificates \
    openjdk-17-jdk \
    libgl1 libglu1-mesa libxrender1 libxrandr2 libxi6 libxtst6 libx11-xcb1 xvfb \
    qemu-kvm \
    ffmpeg socat \
    python3 python3-pip \
    && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL https://deb.nodesource.com/setup_lts.x | bash - \
 && apt-get install -y nodejs \
 && npm install -g npm \
 && rm -rf /var/lib/apt/lists/*

ENV GO_VERSION=1.22.0
RUN wget https://go.dev/dl/go${GO_VERSION}.linux-amd64.tar.gz \
 && tar -C /usr/local -xzf go${GO_VERSION}.linux-amd64.tar.gz \
 && rm go${GO_VERSION}.linux-amd64.tar.gz

ENV PATH="/usr/local/go/bin:$PATH"

ENV ANDROID_SDK_ROOT=/opt/android-sdk
RUN mkdir -p $ANDROID_SDK_ROOT/cmdline-tools

RUN wget https://dl.google.com/android/repository/commandlinetools-linux-11076708_latest.zip \
 && unzip commandlinetools-linux-*.zip -d /tmp \
 && mv /tmp/cmdline-tools $ANDROID_SDK_ROOT/cmdline-tools/latest \
 && rm -rf /tmp/commandlinetools-linux-*.zip

ENV PATH="$ANDROID_SDK_ROOT/cmdline-tools/latest/bin:$ANDROID_SDK_ROOT/platform-tools:$PATH"

RUN yes | sdkmanager \
    "platform-tools" \
    "emulator" \
    "platforms;android-34" \
    "system-images;android-34;google_apis;x86_64"

RUN echo "no" | avdmanager create avd \
    -n pixel \
    -k "system-images;android-34;google_apis;x86_64"

COPY start-emu.sh /start-emu.sh
RUN chmod +x /start-emu.sh