# VBScript file handler for Ubuntu

This project includes a Bash command-line front end and a VBScript file handler. The VBScript runs through Wine's Windows Script Host (`cscript.exe`); `run-handler.sh` converts Ubuntu paths to Wine paths.

## Download all project files

Install `vbsh` as a command, then download the repository archive (including the tracked `.gitignore`):

```bash
mkdir -p "$HOME/.local/bin"
install -m 755 vbsh run-handler.sh "$HOME/.local/bin/"
install -m 644 handler.vbs "$HOME/.local/bin/"
export PATH="$HOME/.local/bin:$PATH"
vbsh rdt /bdownload /all
```

The command creates `./VB-SCRIPT-HANDELR`. You can provide a different, non-existing destination as the fourth argument:

```bash
vbsh rdt /bdownload /all ./vbsh-copy
```

It downloads the `main` branch archive from this repository, extracts tracked project files, and fails if the destination already exists. It does not download Git metadata.

## Requirements for file operations

Install Wine and its `winepath` utility:

```bash
sudo apt update
sudo apt install wine
```

On first use, Wine may perform initial setup.

## File operations

```bash
vbsh list <directory>
vbsh read <file>
vbsh write <new-file> <text>
vbsh mkdir <new-directory>
```

Examples:

```bash
vbsh mkdir ./demo
vbsh write ./demo/hello.txt "Hello from VBScript"
vbsh list ./demo
vbsh read ./demo/hello.txt
```

`write` creates a new file and fails rather than overwriting an existing file. `mkdir` creates one directory level; its parent directory must already exist. Quote paths and text containing spaces so they are passed as single arguments.
