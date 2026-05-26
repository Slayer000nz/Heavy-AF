# Heavy-AF

A Business Central AL extension project.

## Project Structure

```
Heavy-AF/
├── .editorconfig              # Editor configuration
├── .gitignore                 # Git ignore rules
├── .vscode/
│   ├── launch.json            # Debug/deployment configuration
│   └── settings.json          # AL language and editor settings
├── app.json                   # Extension manifest
├── src/                       # Source code
│   ├── codeunit/              # Business logic codeunits
│   ├── controladdin/          # Custom JavaScript/HTML controls
│   ├── enum/                  # Enumeration definitions
│   ├── enumextension/         # Enum extensions
│   ├── interface/             # Interface definitions
│   ├── page/                  # UI pages (lists, cards)
│   ├── pageextension/         # Page extensions
│   ├── permissionset/         # Permission set definitions
│   ├── query/                 # Query objects
│   ├── report/                # Report objects
│   ├── table/                 # Table definitions
│   ├── tableextension/        # Table extensions
│   └── xmlport/               # Data import/export
├── test/                      # Test codeunits
│   └── codeunit/              # Test codeunits
├── translations/              # Translation files (.xlf)
└── docs/                      # Documentation
    ├── architecture.md        # Architecture overview
    ├── contributing.md        # Contribution guidelines
    └── setup.md               # Development setup guide
```

## Getting Started

1. Install [Visual Studio Code](https://code.visualstudio.com/) and the [AL Language Extension](https://marketplace.visualstudio.com/items?itemName=ms-dynamics-smb.al).
2. Clone this repository and open it in VS Code.
3. Download AL symbols (**Ctrl+Shift+P** → `AL: Download Symbols`).
4. Press **F5** to deploy to your Business Central sandbox.

See [docs/setup.md](docs/setup.md) for detailed setup instructions.

## Documentation

- [Development Setup](docs/setup.md)
- [Architecture Overview](docs/architecture.md)
- [Contributing Guidelines](docs/contributing.md)

## Object ID Ranges

| Range         | Purpose            |
|---------------|---------------------|
| 50100 - 50149 | Application objects |
| 50150 - 50199 | Test objects        |
