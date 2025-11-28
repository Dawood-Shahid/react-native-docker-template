ARG NODE_VERSION=20.18.0-bookworm
FROM node:${NODE_VERSION}

ARG PROJECT_NAME=MyReactNativeApp
ARG PNPM_VERSION=9.12.3
ARG RN_CLI_VERSION=14.1.0

ENV PROJECT_NAME=$PROJECT_NAME
ENV JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64
ENV ANDROID_HOME=/opt/android-sdk
ENV PATH=$PATH:$JAVA_HOME/bin:$ANDROID_HOME/tools:$ANDROID_HOME/tools/bin:$ANDROID_HOME/platform-tools

WORKDIR /workspace

RUN apt-get update && apt-get install -y \
    openjdk-17-jdk \
    wget \
    unzip \
    git \
    python3 \
    python3-pip \
    build-essential \
    curl \
    vim \
    nano \
    && rm -rf /var/lib/apt/lists/*

RUN npm install -g pnpm@${PNPM_VERSION} @react-native-community/cli@${RN_CLI_VERSION}

RUN mkdir -p $ANDROID_HOME && \
    cd $ANDROID_HOME && \
    wget https://dl.google.com/android/repository/commandlinetools-linux-9477386_latest.zip && \
    unzip commandlinetools-linux-9477386_latest.zip && \
    rm commandlinetools-linux-9477386_latest.zip && \
    mkdir -p cmdline-tools/latest && \
    mv cmdline-tools/* cmdline-tools/latest/ || true

RUN yes | $ANDROID_HOME/cmdline-tools/latest/bin/sdkmanager --licenses || true && \
    $ANDROID_HOME/cmdline-tools/latest/bin/sdkmanager \
    "platform-tools" \
    "platforms;android-34" \
    "build-tools;34.0.0" || true

RUN useradd -m -s /bin/bash developer && \
    chown -R developer:developer /workspace
USER developer

WORKDIR /workspace/$PROJECT_NAME

EXPOSE 8081 3000

CMD ["pnpm", "start"]