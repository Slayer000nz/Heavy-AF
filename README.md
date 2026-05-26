# Heavy-AF

A Dynamics 365 Business Central extension built with AL.

## Prerequisites

Before you begin, make sure you have the following installed:

- **[Git](https://git-scm.com/downloads)** — version control
- **[Visual Studio Code](https://code.visualstudio.com/)** — recommended editor for AL development
- **[AL Language extension for VS Code](https://marketplace.visualstudio.com/items?itemName=ms-dynamics-smb.al)** — provides AL language support, IntelliSense, and debugging tools
- **A Business Central sandbox environment** — required for deploying and testing the extension (see [Setting Up a Sandbox Environment](#setting-up-a-sandbox-environment) below)

## Cloning the Repository

1. Open a terminal and navigate to the directory where you want to store the project:

   ```bash
   cd ~/projects
   ```

2. Clone the repository:

   ```bash
   git clone https://github.com/Slayer000nz/Heavy-AF.git
   ```

3. Navigate into the project directory:

   ```bash
   cd Heavy-AF
   ```

## Setting Up the Development Environment

### 1. Install Visual Studio Code

Download and install [VS Code](https://code.visualstudio.com/) for your operating system.

### 2. Install the AL Language Extension

1. Open VS Code.
2. Go to the **Extensions** view (`Ctrl+Shift+X`).
3. Search for **AL Language** (published by Microsoft).
4. Click **Install**.

Alternatively, install it from the command line:

```bash
code --install-extension ms-dynamics-smb.al
```

### 3. Configure the Workspace

1. Open the project folder in VS Code:

   ```bash
   code ~/projects/Heavy-AF
   ```

2. When prompted, allow VS Code to configure the AL project.
3. If a `launch.json` file is not present (it is excluded by `.gitignore`), create one at `.vscode/launch.json` with the following template:

   ```json
   {
     "version": "0.2.0",
     "configurations": [
       {
         "name": "Your own server",
         "request": "launch",
         "type": "al",
         "environmentType": "Sandbox",
         "environmentName": "YourEnvironmentName",
         "startupObjectId": 0,
         "startupObjectType": "Page",
         "breakOnError": "All",
         "launchBrowser": true,
         "enableLongRunningSqlStatements": true,
         "enableSqlInformationDebugger": true
       }
     ]
   }
   ```

   Replace `YourEnvironmentName` with the name of your Business Central sandbox environment.

### 4. Download Symbols

Symbols are required for IntelliSense and compilation:

1. Open the **Command Palette** in VS Code (`Ctrl+Shift+P`).
2. Run the command **AL: Download Symbols**.
3. If prompted, sign in with your Business Central credentials.

## Setting Up a Sandbox Environment

You need access to a Business Central environment to deploy and test the extension. There are two main options:

### Option A: Business Central Online Sandbox

1. Go to the [Business Central Admin Center](https://businesscentral.dynamics.com/).
2. Create a new **Sandbox** environment or use an existing one.
3. Update your `launch.json` to point to this environment.

### Option B: Local Docker Container

Use [BcContainerHelper](https://github.com/microsoft/navcontainerhelper) to run Business Central locally in Docker:

1. Install **Docker Desktop** from [docker.com](https://www.docker.com/products/docker-desktop/).

2. Install the BcContainerHelper PowerShell module:

   ```powershell
   Install-Module BcContainerHelper -Force
   ```

3. Create a local container:

   ```powershell
   New-BcContainer `
     -accept_eula `
     -containerName "heavy-af-dev" `
     -artifactUrl (Get-BcArtifactUrl -type Sandbox -country us -select Latest) `
     -auth UserPassword `
     -credential (New-Object PSCredential 'admin', (ConvertTo-SecureString 'P@ssword1' -AsPlainText -Force)) `
     -updateHosts
   ```

4. Update `launch.json` to connect to the local container:

   ```json
   {
     "version": "0.2.0",
     "configurations": [
       {
         "name": "Docker (heavy-af-dev)",
         "request": "launch",
         "type": "al",
         "environmentType": "OnPrem",
         "server": "http://heavy-af-dev",
         "serverInstance": "BC",
         "authentication": "UserPassword",
         "startupObjectId": 0,
         "startupObjectType": "Page",
         "breakOnError": "All",
         "launchBrowser": true
       }
     ]
   }
   ```

## Building and Deploying

1. Open the project in VS Code.
2. Press `Ctrl+Shift+P` and run **AL: Publish** (or press `F5`) to compile and deploy the extension to your sandbox environment.
3. The browser will open with Business Central, and your extension will be loaded.

## Project Structure

| Path / Pattern | Description |
|---|---|
| `.gitignore` | Ignores build artifacts, symbols, and environment-specific files |
| `.vscode/` | Editor configuration (excluded from version control) |
| `.alpackages/` | Downloaded symbol packages (excluded from version control) |
| `*.app` | Compiled extension packages (excluded from version control) |

## Troubleshooting

- **Symbols not downloading:** Ensure your `launch.json` is correctly configured and you are signed in to the right Business Central tenant.
- **Build errors after pulling changes:** Run **AL: Download Symbols** again to refresh dependencies.
- **Docker container issues:** Make sure Docker Desktop is running and you have sufficient resources allocated (at least 8 GB RAM recommended for the container).

## Contributing

1. Create a new branch for your feature or fix:

   ```bash
   git checkout -b feature/your-feature-name
   ```

2. Make your changes and commit them:

   ```bash
   git add -A
   git commit -m "Add your descriptive commit message"
   ```

3. Push your branch and open a pull request:

   ```bash
   git push origin feature/your-feature-name
   ```