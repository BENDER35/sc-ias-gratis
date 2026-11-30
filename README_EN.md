# sc-ias-gratis

[Español](README.md) · [English](README_EN.md) · [Bable/Asturianu](README_AST.md) · [Guía ES](GUIA_DIDACTICA.md) · [Guía EN](GUIA_DIDACTICA_EN.md) · [Guía AST](GUIA_DIDACTICA_AST.md)

> Documentation available in Spanish, English and Asturian (bable).

## Description

Instalador por terminal de CLIs de IA con plan gratuito, con menú interactivo, espejo automático GitHub ⇄ GitLab, verificación y release en ZIP.

## Main files

- `install_ias.sh`
- `scripts/mirror.sh`
- `scripts/release.sh`
- `scripts/verify.sh`


## Requirements

- Git and a Bash terminal (Linux, macOS or WSL).
- Python 3 or PowerShell depending on the script.
- Execute permission: `chmod +x *.sh`.

## Installation

```bash
git clone https://github.com/BENDER35/sc-ias-gratis.git
cd sc-ias-gratis
chmod +x *.sh scripts/*.sh 2>/dev/null || true
```

## Usage

```bash
git clone https://github.com/BENDER35/sc-ias-gratis.git
cd sc-ias-gratis
chmod +x install_ias.sh scripts/*.sh
./install_ias.sh
./install_ias.sh --list     # lista las herramientas y sus comandos
./install_ias.sh --all      # instala todas
```

Run `--help` to see the actual options.

## Automatic mirror

Bidirectional synchronization GitHub ↔ GitLab using GitHub Actions and GitLab CI. Tokens are stored as secrets (`GITLAB_TOKEN` on GitHub, `GH_TOKEN` on GitLab).

- GitHub: `BENDER35/sc-ias-gratis`
- GitLab: `BENDER_5000/sc-ias-gratis`

To force a manual sync, run `scripts/mirror-to-gitlab.sh` or `scripts/mirror-to-github.sh`.

## License

See the `LICENSE` file in the repository.

## Windows usage

- **WSL2 (recommended):** run `wsl --install`, open Ubuntu and use the `.sh` scripts as on Linux.
- **Native PowerShell:** the mirror scripts have `.ps1` versions in `scripts/`:

```powershell
$env:GITLAB_TOKEN = "your-gitlab-token"
.\scripts\mirror-to-gitlab.ps1
$env:GH_TOKEN = "your-github-token"
.\scripts\mirror-to-github.ps1
```

- If the main script is Bash-only, run it from WSL or Git Bash.
