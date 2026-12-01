# Guía didáctica: SC Lab of LOC — Local Cybersecurity Lab (Defensive)

[Español](README.md) · [English](README_EN.md) · [Bable/Asturianu](README_AST.md) · [Guía ES](GUIA_DIDACTICA.md) · [Guía EN](GUIA_DIDACTICA_EN.md) · [Guía AST](GUIA_DIDACTICA_AST.md)

## Oxetivu

Aprender a usar `scripts/analysis/analyze_sample.sh` pasu a pasu, entender cada opción y comprobar el resultáu.

## Antes d’empezar

Educational / defensive only. This repository helps you build an isolated local cybersecurity lab to learn safely: network isolation, Office hardening, macro analysis, and detection. It does not contain malware, backdoors, remote-access tooling, or instructions for unauthorized access.

## Pasu 1. Preparar l’entornu

```bash
git clone https://github.com/BENDER35/sc_lab_of_loc.git
cd sc_lab_of_loc
chmod +x scripts/analysis/analyze_sample.sh
```

## Pasu 2. Probar de forma segura

Executa primero l’ayuda o’l modo simulación (si esiste) y llee la salida:

```bash
./scripts/analysis/analyze_sample.sh --help
```

## Pasu 3. Executar un casu real

```bash
- Linux host with VirtualBox (`VBoxManage`).
- At least 16 GB RAM recommended for two VMs.
- Windows evaluation VM **you own/control** and a Linux VM (e.g., REMnux/Ubuntu) for analysis.
- No bridged adapter for lab VMs unless you explicitly know why.
The script creates/uses a host-only or internal network profile and prints VM attachment commands. **Do not attach lab VMs to bridged/NAT if you want strict isolation.**
Run PowerShell as Administrator in the Windows VM:
```

## Pasu 4. Comprobar

- Mira los ficheros xeneraos y la salida de terminal.
- Usa `git status` pa confirmar que nun hai cambeos inesperaos.
- Si da fallu, vuelve executar con `--help` y revisa los requisitos.

## Exercicios

1. Executa el script con cada opción principal y anota les diferencies.
2. Cambia un parámetru y esplica cómo cambia’l resultáu.
3. Restaura l’estáu inicial con `git checkout -- .`.

## Problemes habituales

| Síntoma | Aición |
|---|---|
| `Permission denied` | `chmod +x scripts/analysis/analyze_sample.sh` |
| Falta un módulu de Python | `python3 -m pip install <módulu>` |
| L’espeyu nun sincroniza | Comprueba los secretos `GITLAB_TOKEN` / `GH_TOKEN` |

## Glosariu

- **script**: ficheru con instrucciones pa automatizar una xera.
- **espeyu**: copia idéntica del repositoriu n’otra plataforma.
- **dry-run**: simulación que nun cambia nada.

Pa más contestu: Educational / defensive only. This repository helps you build an isolated local cybersecurity lab to learn safely: network isolation, Office hardening, macro analysis, and detection. It does not contain malware, backdoors, remote-access tooling, or instructions for unauthorized access..

## Apéndiz: Windows

1. Instala WSL2 con `wsl --install` y trabaya dende la distro Ubuntu.
2. Pa sincronizar espeyos dende PowerShell, define `GITLAB_TOKEN` o `GH_TOKEN` y executa’l `.ps1` correspondiente en `scripts/`.
3. Comprueba’l resultáu con `git status` y `git ls-remote` en dambes plataformes.


## Apéndiz: Android

1. Instala Termux dende F-Droid (non de Google Play) y executa `pkg update && pkg install git openssh`.
2. Clona’l repositoriu: `git clone <url> && cd <repo>`.
3. Pa sincronizar espeyos dende’l móvil, define `GITLAB_TOKEN` o `GH_TOKEN` y executa `scripts/mirror-to-gitlab.termux.sh` o `scripts/mirror-to-github.termux.sh`.
4. Comprueba con `git status`, `git ls-remote` y viendo los cambios na otra plataforma.


## Apéndiz: versión de Windows (.NET)

1. Instala’l SDK de .NET 10 y abre PowerShell en `dotnet/MirrorNet`.
2. Compila con `dotnet publish -c Release -r win-x64 --self-contained false`.
3. Define `GITLAB_TOKEN` o `GH_TOKEN` y executa `MirrorNet.exe --to=gitlab` o `--to=github`.
4. El programa comprueba cada códigu de salida de `git` y avisa si da fallu daqué.
