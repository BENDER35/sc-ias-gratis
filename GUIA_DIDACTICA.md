# Guía didáctica: sc-ias-gratis

[Español](README.md) · [English](README_EN.md) · [Bable/Asturianu](README_AST.md) · [Guía ES](GUIA_DIDACTICA.md) · [Guía EN](GUIA_DIDACTICA_EN.md) · [Guía AST](GUIA_DIDACTICA_AST.md)

## Objetivo

Aprender a usar `install_ias.sh` paso a paso, entender qué hace cada opción y saber comprobar el resultado.

## Antes de empezar

Instalador por terminal de CLIs de IA con plan gratuito, con menú interactivo, espejo automático GitHub ⇄ GitLab, verificación y release en ZIP.

## Paso 1. Preparar el entorno

```bash
git clone https://github.com/BENDER35/sc-ias-gratis.git
cd sc-ias-gratis
chmod +x install_ias.sh
```

## Paso 2. Probar sin efectos

Ejecuta primero el modo de ayuda o simulación (si existe) y lee la salida:

```bash
./install_ias.sh --help
```

## Paso 3. Ejecutar un caso real

```bash
git clone https://github.com/BENDER35/sc-ias-gratis.git
cd sc-ias-gratis
chmod +x install_ias.sh scripts/*.sh
./install_ias.sh
./install_ias.sh --list     # lista las herramientas y sus comandos
./install_ias.sh --all      # instala todas
```

## Paso 4. Verificar

- Revisa los archivos generados y la salida por terminal.
- Comprueba que no se han modificado archivos inesperados con `git status`.
- Si algo falla, vuelve a ejecutar con `--help` y revisa los requisitos.

## Ejercicios propuestos

1. Ejecuta el script con cada opción principal y anota la diferencia.
2. Cambia un parámetro y explica cómo cambia el resultado.
3. Restaura el estado inicial con `git checkout -- .`.

## Solución de problemas

| Síntoma | Acción |
|---|---|
| `Permission denied` | `chmod +x install_ias.sh` |
| Falta un módulo de Python | `python3 -m pip install <módulo>` |
| El espejo no sincroniza | Comprueba los secretos `GITLAB_TOKEN` / `GH_TOKEN` |

## Glosario

- **script**: archivo con instrucciones para automatizar una tarea.
- **espejo**: copia idéntica del repositorio en otra plataforma.
- **dry-run**: simulación que no modifica nada.

Para más contexto: Instalador por terminal de CLIs de IA con plan gratuito, con menú interactivo, espejo automático GitHub ⇄ GitLab, verificación y release en ZIP..
