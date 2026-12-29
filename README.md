# Comfy CLI skills + prueba

Resumen de lo hecho en esta conversación:

1. **Instalación de comfy-cli** (v1.33.0) en un venv (`/tmp/opencode/venv-comfy`) porque el Python del sistema es PEP 668; se enlazó `comfy` en `/usr/local/bin/comfy`.
   - `pip install -U comfy-cli`
2. **Lectura de skills** empaquetadas en comfy-cli:
   - `comfy skills show comfy-build` (empaquetar una instalación local de ComfyUI en un build en platform.comfy.org y cortar un release).
   - `comfy skills show comfy-deploy` (correr ese release como endpoint serverless).
3. **Sistema de skills** creado en esta carpeta:
   - `skills/` — 6 skills (comfy-build, comfy-deploy y sus referencias).
   - `skill` — script de uso: `./skill list | show <name> | path <name>`.
   - `USAGE.md` — documentación de uso.
   - `test/run-tests.sh` — pruebas (todas pasan).
4. **Referencia**: se clonó https://github.com/Comfy-Org/ComfyUI-Manager en `ComfyUI-Manager/` (extensión de ComfyUI para gestionar custom nodes; instalable también con `comfy install`).

## Uso rápido

```sh
./skill list
./skill show comfy-build
./skill show comfy-deploy
./test/run-tests.sh
```

## Nota

Las mismas skills también están disponibles vía `comfy skills show <name>` (comfy-cli 1.33.0).
