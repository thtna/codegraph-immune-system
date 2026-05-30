# CodeGraph Immune System Backup

This repository contains the permanent backup of the CodeGraph tools along with its self-healing immune system.

## Setup Instructions

If you reinstalled Windows or need to set this up on a new machine:

1. Clone this repository:
   ```bash
   git clone https://github.com/thtna/codegraph-immune-system.git
   cd codegraph-immune-system
   ```
2. Make sure you have [Node.js](https://nodejs.org/) installed.
3. Run the installer:
   ```powershell
   .\install.ps1
   ```
4. Start the immune system in the background:
   ```powershell
   Start-Process powershell.exe -WindowStyle Hidden -ArgumentList "-ExecutionPolicy Bypass -File .\immune_system.ps1"
   ```

The immune system will run silently and ensure CodeGraph is always installed and fully functional. If the installation gets corrupted, it will automatically heal and reinstall it.
