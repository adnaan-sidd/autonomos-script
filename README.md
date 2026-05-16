# dev-bootstrap

An autonomous, production-grade developer workstation bootstrap system.

## Features

- **Modular Design**: Each tool has its own installation/uninstallation logic.
- **Autonomous Agent**: Automatically resolves dependencies, retries on failure, and validates installations.
- **Version Management**: Supports latest stable by default or specific pinned versions.
- **Interactive & Headless**: Use the TUI menu or CLI flags.
- **Self-Healing**: `doctor.sh` for diagnostics and `repair.sh` for fixes.
- **State Tracking**: Remembers what was installed and when.

## Usage

### Interactive Mode
```bash
./install.sh
```

### Headless/CLI Mode
```bash
./install.sh node=20 python=3.12 go=1.24
```

### Diagnostics
```bash
./doctor.sh
```

### Repair
```bash
./repair.sh node
```

### Update All
```bash
./update.sh
```

### Uninstall
```bash
./uninstall.sh node docker
```

## Supported Tools

- **Languages**: Node.js, Python, Java, Go, Rust
- **Mobile**: Flutter, Android Studio
- **AI**: Gemini, Claude, OpenAI CLIs, Ollama
- **Cloud/DevOps**: Docker, Kubernetes (kubectl, Helm, Kind), Terraform, AWS CLI, GitHub CLI
- **Databases**: PostgreSQL, MongoDB
- **GPU**: CUDA Toolkit
- **Utilities**: Git, ZSH, VS Code, and more.

## Structure

- `modules/`: Core logic and tool-specific scripts.
- `configs/`: Version and package configurations.
- `state/`: Persistent state tracking.
- `logs/`: Detailed execution logs.

## Safety Features

- Sudo validation with keep-alive.
- OS and Architecture detection.
- Internet connectivity checks.
- Binary validation post-install.
- Rollback support on failure.
