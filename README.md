# VBScript file handler for Ubuntu

This project is a small VBScript file handler for Ubuntu. The VBScript runs through Wine's Windows Script Host (`cscript.exe`); `run-handler.sh` converts Ubuntu paths to Wine paths and passes the request to the handler.

## Requirements

Install Wine and its `winepath` utility:

```bash
sudo apt update
sudo apt install wine
```

On first use, Wine may perform initial setup. Make the launcher executable once:

```bash
chmod +x run-handler.sh
```

## Usage

```bash
./run-handler.sh list <directory>
./run-handler.sh read <file>
./run-handler.sh write <new-file> <text>
./run-handler.sh mkdir <new-directory>
```

Examples:

```bash
./run-handler.sh mkdir ./demo
./run-handler.sh write ./demo/hello.txt "Hello from VBScript"
./run-handler.sh list ./demo
./run-handler.sh read ./demo/hello.txt
```

`write` creates a new file and fails rather than overwriting an existing file. `mkdir` creates one directory level; its parent directory must already exist. Quote paths and text containing spaces so they are passed as single arguments.
