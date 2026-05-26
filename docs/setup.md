# Development Environment Setup

## Prerequisites

- [Visual Studio Code](https://code.visualstudio.com/)
- [AL Language Extension](https://marketplace.visualstudio.com/items?itemName=ms-dynamics-smb.al) for VS Code
- Access to a Business Central sandbox environment

## Getting Started

1. Clone the repository:

   ```bash
   git clone https://github.com/Slayer000nz/Heavy-AF.git
   ```

2. Open the project folder in Visual Studio Code.

3. When prompted, download the AL symbols for your Business Central environment.

4. Configure the `launch.json` in the `.vscode` folder with your environment details (environment name, tenant, etc.).

5. Press **F5** to deploy the extension to your sandbox environment.

## Configuration

- **app.json** — Main extension manifest. Update the `id`, `name`, `publisher`, and `idRanges` for your project.
- **.vscode/launch.json** — Debug/deployment configuration for your Business Central environment.
- **.vscode/settings.json** — Editor and AL language settings including code analyzers.

## AL Symbol Downloads

After opening the project, use the AL command palette (**Ctrl+Shift+P** → `AL: Download Symbols`) to download the symbols for your target environment.
