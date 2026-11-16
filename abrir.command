#!/bin/bash
# Doble clic para abrir la interfaz.
cd "$(dirname "$0")" || exit 1
exec /usr/bin/arch -arm64 ./venv/bin/python gui.py
