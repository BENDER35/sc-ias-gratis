# Mirror Status
- GitHub: https://github.com/BENDER35/sc_ias_gratis
- GitLab: https://gitlab.com/BENDER_5000/sc_ias_gratis

This project is mirrored between GitHub and GitLab for backup and accessibility.


Instalador por terminal de CLIs de IA con **plan gratuito**, con menú interactivo, espejo automático **GitHub ⇄ GitLab**, verificación y release en ZIP.

- GitHub: <https://github.com/BENDER35/sc-ias-gratis>
- GitLab: <https://gitlab.com/BENDER_5000/sc-ias-gratis>

> Las condiciones de los planes gratuitos cambian con el tiempo. El instalador no guarda claves ni tokens: cada CLI te pedirá iniciar sesión por su propio mecanismo. Consulta siempre la documentación oficial enlazada más abajo antes de usar una herramienta en producción.

## Herramientas incluidas

| # | Herramienta | Comando | Modalidad gratuita | Instalación |
|---|---|---|---|---|
| 1 | [opencode](https://opencode.ai/) | `opencode` | Código abierto; permite modelos locales (Ollama) sin cuenta | Script oficial (`curl`), fallback npm |
| 2 | [Claude Code](https://docs.anthropic.com/en/docs/claude-code) | `claude` | Acceso gratuito limitado según cuenta Anthropic | npm |
| 3 | [Gemini CLI](https://github.com/google-gemini/gemini-cli) | `gemini` | Cuota gratuita con cuenta Google / Gemini API | npm |
| 4 | [OpenAI Codex CLI](https://developers.openai.com/codex/cli/) | `codex` | Acceso gratuito limitado con cuenta ChatGPT | npm |
| 5 | [GitHub Copilot CLI](https://docs.github.com/en/copilot) | `copilot` | Plan Copilot Free con cuota mensual | npm |
| 6 | [Qwen Code](https://github.com/QwenLM/qwen-code) | `qwen` | Cuota diaria gratuita con cuenta Alibaba Cloud | npm |
| 7 | [Ollama](https://ollama.com/) | `ollama` | 100 % local y gratuito, sin cuenta | Script oficial / Homebrew |
| 8 | [Aider](https://aider.chat/) | `aider` | Código abierto; usa claves propias (muchas con cuota gratuita) | `pipx` / `pip --user` |

## Instalación

```bash
git clone https://github.com/BENDER35/sc-ias-gratis.git
cd sc-ias-gratis
chmod +x install_ias.sh scripts/*.sh
./install_ias.sh
```

Menú interactivo:

- `↑` / `↓` mover el cursor
- `Espacio` marcar/desmarcar
- `a` seleccionar todas, `n` no seleccionar ninguna
- `Enter` instalar las seleccionadas, `q` salir

Modo no interactivo:

```bash
./install_ias.sh --list     # lista las herramientas y sus comandos
./install_ias.sh --all      # instala todas
./install_ias.sh --all --force  # reinstala aunque ya estén presentes
```

Al terminar se muestra un resumen con `OK`, `OMITIDA` o `ERROR` para cada herramienta y la ruta del ejecutable. Si npm/pipx instalan en `~/.local`, añade `export PATH="$HOME/.local/bin:$PATH"` a tu shell.

## Espejo automático bidireccional

Cada push a `main` se replica en la otra plataforma:

- **GitHub Actions** (`.github/workflows/mirror.yml`) empuja a GitLab con `GITLAB_TOKEN`.
- **GitLab CI** (`.gitlab-ci.yml`) empuja a GitHub con `GH_TOKEN`.

Ambos usan `scripts/mirror.sh`, que:

1. Consulta la rama de destino antes de escribir.
2. Si el SHA ya coincide, no hace nada (esto **evita el bucle infinito** entre plataformas).
3. Si el destino contiene commits que no están en el origen, aborta para no perder historial.
4. Empuja con `--force-with-lease` para proteger cambios concurrentes.

Los tokens se guardan como secretos enmascarados (`GITLAB_TOKEN` en GitHub, `GH_TOKEN` en GitLab). `mirror.sh` los inyecta en la URL solo en memoria y redacta cualquier salida, por lo que no quedan en los logs ni en `git remote -v`.

### Reconfiguración manual

```bash
gh secret set GITLAB_TOKEN --repo BENDER35/sc-ias-gratis
glab api --method POST /projects/89453204/variables \
  -f key=GH_TOKEN -f value="$(gh auth token)" -f masked=true -f protected=true
```

Sincronización manual desde un clon local con ambos remotos:

```bash
./scripts/mirror.sh github https://github.com/BENDER35/sc-ias-gratis.git main
./scripts/mirror.sh gitlab https://gitlab.com/BENDER_5000/sc-ias-gratis.git main
```

## Verificación

```bash
./scripts/verify.sh          # comprobaciones locales + remotas
./scripts/verify.sh --local  # solo comprobaciones locales
```

Comprueba sintaxis de los scripts, presencia de archivos, remotos accesibles, igualdad de SHA en `main`, existencia de los secretos de CI y del release.

## Release

```bash
./scripts/release.sh v1.0.0
```

Genera `sc-ias-gratis-v1.0.0.zip` (sin `.git`), crea el tag y la release en GitHub con el ZIP como asset, y publica la release en GitLab enlazando el mismo asset y el archivo del repositorio.

## Estructura

```
.
├── install_ias.sh              # menú interactivo
├── scripts/
│   ├── mirror.sh               # espejo seguro GitHub ⇄ GitLab
│   ├── verify.sh               # verificación
│   └── release.sh              # ZIP + release en ambas plataformas
├── .github/workflows/mirror.yml
├── .gitlab-ci.yml
└── README.md
```

Licencia: MIT.

El espejo se verifica en ambas direcciones: un push en GitHub se replica en GitLab
mediante GitHub Actions, y un push en GitLab se replica en GitHub mediante GitLab CI.
El script `mirror.sh` compara SHA antes de empujar, por lo que un commit ya
sincronizado no genera nuevos pipelines.

## Uso en Windows

- **WSL2 (recomendado):** `wsl --install`, después abre Ubuntu y ejecuta los scripts `.sh` como en Linux.
- **PowerShell nativo:** los scripts de espejo tienen versión `.ps1` en `scripts/`:

```powershell
$env:GITLAB_TOKEN = "tu-token-de-gitlab"
.\scripts\mirror-to-gitlab.ps1
$env:GH_TOKEN = "tu-token-de-github"
.\scripts\mirror-to-github.ps1
```

- Si el script principal solo existe en Bash, ejecútalo desde WSL o Git Bash.


## Uso en Android

- **Termux (recomendado):** instala Termux desde F-Droid y ejecuta `pkg update && pkg install git openssh`; después clona el repositorio con `git clone <url>`.
- **Scripts de espejo para Termux:** están en `scripts/` con el sufijo `.termux.sh`:

```bash
export GITLAB_TOKEN="tu-token-de-gitlab"
./scripts/mirror-to-gitlab.termux.sh
export GH_TOKEN="tu-token-de-github"
./scripts/mirror-to-github.termux.sh
```

- Los scripts `.sh` originales también funcionan en Termux. Si alguna herramienta requiere escritorio, usa `proot-distro install ubuntu`.


## Versión Windows (.NET)

El espejo también está implementado en C#/.NET 10 en `dotnet/MirrorNet`:

```powershell
cd dotnet\MirrorNet
dotnet publish -c Release -r win-x64 --self-contained false
$env:GITLAB_TOKEN = "tu-token-de-gitlab"
.\bin\Release\net10.0\win-x64\publish\MirrorNet.exe --to=gitlab
$env:GH_TOKEN = "tu-token-de-github"
.\bin\Release\net10.0\win-x64\publish\MirrorNet.exe --to=github
```

Los repositorios de destino ya vienen configurados en `mirror.json`; también puedes indicarlos con `--repo=owner/name.git`.

<!-- PLATAFORMAS:INICIO -->
## Plataformas: Windows · Android (APK) · Termux y espejo GitHub <-> GitLab

| Plataforma | Versión en este repo | Uso |
|---|---|---|
| Linux | Programa principal del repo (`install_ias.sh`) | Ejecuta el programa como indica el README principal |
| Windows | `windows/sc-ias-gratis.cmd` / `windows/sc-ias-gratis.ps1` | `powershell -ExecutionPolicy Bypass -File windows\sc-ias-gratis.ps1 --list` · `windows\sc-ias-gratis.cmd` |
| Android (APK) | `android/sc-ias-gratis.apk` (WebView + puente a Termux) | Instala el APK y pulsa «Ejecutar en Termux» (requiere Termux de F-Droid) |
| Termux | `termux/sc-ias-gratis.sh` | `bash termux/sc-ias-gratis.sh --install` · `bash termux/sc-ias-gratis.sh --list` · `bash termux/sc-ias-gratis.sh --run 1` |

- **Espejo bidireccional automático:** GitHub: https://github.com/BENDER35/sc-ias-gratis · GitLab: https://gitlab.com/BENDER_5000/sc-ias-gratis
- GitLab → GitHub: *push mirror* nativo de GitLab (Settings → Repository → Mirroring) + respaldo `mirror-pull-gitlab.yml`.
- GitHub → GitLab: workflow `mirror-to-gitlab.yml` + `scripts/mirror.sh --to gitlab` (sin `--force`; si diverge, avisa).
- Verificar sin escribir: `bash scripts/mirror.sh --to gitlab --verify` y `bash scripts/mirror.sh --to github --verify`.
- Detalle completo y comandos de compilación: [`PLATAFORMAS.md`](PLATAFORMAS.md).
<!-- PLATAFORMAS:FIN -->

---

## Versión para Linux de bajos recursos / equipos antiguos (release aparte)

Se publica una release separada **`v2026.12.20-lowres`** pensada para equipos con pocos recursos o hardware antiguo.

### Artefactos (según el proyecto)
- `*-linux-portable.zip` / `.tar.gz`: paquete portable para Linux (scripts/JAR/binarios incluidos cuando aplica).
- `*_all.deb` / `*_amd64.deb`: paquete Debian/Ubuntu.
- `*-windows-x64.zip`: ejecutable/paquete para Windows x64 (cuando aplica).
- `*-linux-x64.zip`, `*-linux-arm64.zip`, `*-linux-armhf.zip`: binarios Linux (cuando aplica).
- `*.jar`: ejecutable Java (requiere JRE 8+), opción ligera para equipos antiguos.

### Recomendaciones para equipos antiguos / bajos recursos
- Preferir el binario/script/ JAR más simple (menor RAM/CPU).
- En Linux usar `.deb` o el paquete portable `.tar.gz`.
- Evitar modos con historial completo o ejecución paralela masiva; usar opciones de límite cuando existan.
- No requiere GPU ni servicios en segundo plano.
