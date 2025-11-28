#!/bin/bash
set -e

PROJECT_NAME=${1:-"MyReactNativeApp"}
REPO_URL="https://github.com/Dawood-Shahid/react-native-docker-template"

echo "🚀 Setting up React Native project: $PROJECT_NAME"

if [ -d "$PROJECT_NAME" ]; then
    echo "❌ Directory $PROJECT_NAME already exists!"
    exit 1
fi

echo "📥 Downloading template..."
if command -v gh &> /dev/null; then
    gh repo clone Dawood-Shahid/react-native-docker-template $PROJECT_NAME
else
    git clone $REPO_URL.git $PROJECT_NAME
fi

cd $PROJECT_NAME

echo "📱 Creating React Native project..."
make init PROJECT_NAME=$PROJECT_NAME

echo "🐳 Building Docker environment..."
make build PROJECT_NAME=$PROJECT_NAME

echo "✅ Setup complete!"
echo ""
echo "🚀 Next steps:"
echo "  cd $PROJECT_NAME"
echo "  make up"
echo "  make shell"
echo ""
echo "📱 Metro bundler: http://localhost:8081"