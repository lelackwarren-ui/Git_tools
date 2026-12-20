# W-Tech Git Environment

### Enhance your Git workflow directly from your Ubuntu terminal.

A collection of Bash tools, Git aliases, terminal customizations and repository utilities designed to make everyday Git operations faster, easier and more convenient.

---

<div align="center">

![Ubuntu](https://img.shields.io/badge/Ubuntu-E95420?style=for-the-badge&logo=ubuntu&logoColor=white)
![Bash](https://img.shields.io/badge/Bash-121011?style=for-the-badge&logo=gnubash&logoColor=white)
![Git](https://img.shields.io/badge/Git-F05032?style=for-the-badge&logo=git&logoColor=white)
![Shell Script](https://img.shields.io/badge/Shell_Script-4EAA25?style=for-the-badge&logo=gnubash&logoColor=white)

![Version](https://img.shields.io/badge/Version-1.0-blue?style=flat-square)
![Platform](https://img.shields.io/badge/Platform-Linux-lightgrey?style=flat-square)
![License](https://img.shields.io/badge/License-MIT-green?style=flat-square)

</div>

---

## Overview

W-Tech Git Environment is a terminal customization project developed to improve the Git experience on Ubuntu.

Instead of repeatedly typing long Git commands, users can access custom aliases, repository information, branch management tools and a dynamic terminal prompt.

The project integrates directly into Bash through an installation script that configures the user's `.bashrc`.

## Features

### 1. Git Aliases

Quick access to frequently used Git commands.

| Alias | Description |
|---|---|
| `gs` | Display Git status |
| `ga` | Add files |
| `gaa` | Add all changes |
| `gc` | Create a commit |
| `gcm` | Commit with a message |
| `gp` | Push changes |
| `gpl` | Pull changes |
| `gf` | Fetch all remotes |
| `gd` | Display differences |
| `gds` | Display staged differences |
| `gl` | Display recent commits |
| `glog` | Display graphical commit history |
| `gb` | List local branches |
| `gba` | List all branches |
| `gst` | Save changes with stash |
| `gpop` | Restore the latest stash |
| `gundo` | Undo the latest local commit |

### 2. Dynamic Git Prompt

Display Git information directly in the Ubuntu terminal.

Example:

```bash
warren@ubuntu:~/Documents/Git_tools [dev*]
$
```

The prompt displays:

| Indicator | Description |
|---|---|
| Branch name | Current Git branch |
| `*` | Modified or staged files |
| `?` | Untracked files |
| `!` | Merge conflicts |
| `↑` | Commits ahead |
| `↓` | Commits behind |

### 3. Repository Tools

Additional commands for repository management and analysis.

| Command | Description |
|---|---|
| `ginfo` | Display repository information |
| `gsummary` | Display repository summary |
| `gbranch` | Interactive branch management |
| `gcleanup` | Preview and clean untracked files |
| `ghistory` | Display commit history |

### 4. Terminal Customization

Customize the appearance of the Git prompt.

Available themes:

- Default
- Minimal

### 5. Bash Completion

Git command and branch completion directly in the terminal.

### 6. Automatic Installation

The installer automatically:

- Checks required dependencies.
- Creates a backup of `.bashrc`.
- Installs configuration files.
- Configures Git aliases.
- Activates the custom prompt.
- Enables Bash completion when available.
- Avoids duplicate configuration blocks.

## Requirements

Before installing, make sure your system has:

- Ubuntu Linux
- Bash
- Git

## Installation

### 1. Clone the repository

```bash
git clone -b dev https://github.com/lelackwarren-ui/Git_tools.git
```

### 2. Enter the project directory

```bash
cd Git_tools
```

### 3. Give execution permissions

```bash
chmod +x installer.sh uninstall.sh
```

### 4. Run the installer

```bash
./installer.sh
```

### 5. Reload Bash

```bash
source ~/.bashrc
```

The W-Tech Git Environment is now ready to use.

## Usage

Once installed, the commands are available directly from the terminal.

### Repository information

```bash
ginfo
```

### Repository summary

```bash
gsummary
```

### Branch management

```bash
gbranch
```

### Commit history

```bash
ghistory
```

Display graphical history:

```bash
ghistory --graph
```

### Repository cleanup

Preview files before deletion:

```bash
gcleanup
```

Clean untracked files:

```bash
gcleanup --apply
```

## Project Structure

```text
Git_tools/
│
├── installer.sh
├── uninstall.sh
│
├── config/
│   ├── aliases.sh
│   ├── prompt.sh
│   ├── colors.sh
│   └── completion.sh
│
├── tools/
│   ├── git-info.sh
│   ├── git-summary.sh
│   ├── git-branch.sh
│   ├── git-cleanup.sh
│   └── git-history.sh
│
├── themes/
│   ├── default.sh
│   └── minimal.sh
│
├── docs/
│   ├── INSTALLATION.md
│   ├── COMMANDS.md
│   └── CONFIGURATION.md
│
└── README.md
```

## Configuration

Configuration files are installed in:

```bash
~/.config/wtech-git/
```

Main configuration modules:

| File | Description |
|---|---|
| `aliases.sh` | Git command shortcuts |
| `prompt.sh` | Dynamic terminal prompt |
| `colors.sh` | Terminal colors |
| `completion.sh` | Bash completion |

## Uninstallation

To remove W-Tech Git Environment:

Navigate to the repository directory and execute:

```bash
./uninstall.sh
```

The uninstaller removes the W-Tech configuration from `.bashrc` and deletes its installed files.

The original `.bashrc` backup is preserved.

## Documentation

Additional documentation is available in the `docs/` directory.

- [Installation Guide](docs/INSTALLATION.md)
- [Available Commands](docs/COMMANDS.md)
- [Configuration Guide](docs/CONFIGURATION.md)

## Author

<div align="center">

### W-Tech

**GitHub:** [@lelackwarren-ui](https://github.com/lelackwarren-ui)

[![GitHub](https://img.shields.io/badge/GitHub-W--Tech-181717?style=for-the-badge&logo=github)](https://github.com/lelackwarren-ui)

</div>

## License

This project is distributed under the MIT License.

See the [LICENSE](LICENSE) file for more information.

---

<div align="center">

**W-Tech | Git Environment**

*Making Git easier, one command at a time.*

</div>