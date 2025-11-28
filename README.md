# 🐳 React Native Docker Template

One-command React Native development environment with Docker, TypeScript, and ESLint.

## ✨ Features

- 🐳 **Complete Docker Environment** - Node.js, Android SDK, development tools
- 📱 **React Native + TypeScript** - Modern development setup
- 🔧 **ESLint + Prettier** - Code quality and formatting
- 🚀 **Hot Reload** - Instant development feedback
- 📦 **pnpm** - Faster package management
- 🪝 **Git Hooks** - Pre-commit linting and type checking
- 🌐 **Cross-Platform** - Works on macOS, Windows, Linux

## 🚀 Quick Start

### Option 1: One-Command Setup

```bash
curl -sSL https://raw.githubusercontent.com/Dawood-Shahid/react-native-docker-template/main/scripts/setup.sh | bash -s MyProjectName
```

### Option 2: Manual Setup

```bash
git clone https://github.com/Dawood-Shahid/react-native-docker-template.git
cd react-native-docker-template
make init PROJECT_NAME=MyProjectName
make build
make up
```

## 📱 Development

```bash
# Start development environment
make up

# Open container shell
make shell

# Inside container - run React Native
npx react-native run-android
npx react-native run-ios  # macOS only

# View logs
make logs

# Stop environment
make down
```

## 🛠️ Available Commands

| Command                        | Description                     |
| ------------------------------ | ------------------------------- |
| `make init PROJECT_NAME=MyApp` | Create new React Native project |
| `make build`                   | Build Docker image              |
| `make up`                      | Start development environment   |
| `make down`                    | Stop containers                 |
| `make shell`                   | Open container shell            |
| `make logs`                    | View container logs             |
| `make clean`                   | Clean Docker resources          |

## 📋 Requirements

- **Docker Desktop** (macOS/Windows) or **Docker Engine** (Linux)
- **8GB+ RAM** recommended
- **10GB+ disk space** for Docker images

## 🌐 Platform Support

| Platform    | Status          | Notes                              |
| ----------- | --------------- | ---------------------------------- |
| **macOS**   | ✅ Full Support | iOS + Android development          |
| **Windows** | ✅ Android Only | Requires WSL2 for best performance |
| **Linux**   | ✅ Android Only | Native performance                 |

## 🔧 Configuration

Copy `.env.example` to `.env` and customize:

```env
PROJECT_NAME=MyApp
NODE_VERSION=20.18.0-bookworm
PNPM_VERSION=9.12.3
METRO_PORT=8081
```

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch
3. Commit your changes
4. Push to the branch
5. Open a Pull Request

## 📄 License

MIT License - see [LICENSE](LICENSE) file for details.

## 🆘 Troubleshooting

### Common Issues

**Port already in use:**

```bash
make down  # Stop existing containers
```

**Permission denied (Linux):**

```bash
sudo usermod -aG docker $USER  # Add user to docker group
# Logout and login again
```

**Slow performance (Windows):**

- Use WSL2 filesystem (not /mnt/c/)
- Enable WSL2 integration in Docker Desktop

For more help, see [docs/TROUBLESHOOTING.md](docs/TROUBLESHOOTING.md)
