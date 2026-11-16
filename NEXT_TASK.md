# NEXT_TASK — Prompt para la próxima sesión

Última actualización: 2026-11-16

```
Proyecto: ~/Projects/predicacion-calendar (Python; remoto origin GitHub público, push solo si el usuario lo pide).
Sincroniza el cuadro de salidas de predicación (foto -> Gemini -> texto -> Google Calendar "Predicacion - Congre Media Agua").

ESTADO: funciona. Correr: ~/Desktop/"Salidas de Predicación.app" (o ./venv/bin/python gui.py, o abrir.command); consola: sync.py <archivo.txt>.
Tests: ./venv/bin/python -m py_compile *.py && ./venv/bin/python test_parse.py (7 ok).

COMPLETADO (2026-11-16): el lanzador del escritorio no andaba tras mudar el proyecto (venv inexistente). Recreado venv con
Python.org 3.13, creada la app del escritorio y arreglado el error "incompatible architecture (have arm64, need x86_64)"
usando `arch -arm64` (también en abrir.command). Verificado abriendo la GUI; el usuario va a probar el doble clic.
COMPLETADO (2026-10-03): fix de .status_code -> .code en extract.py (errores de google-genai).

PRÓXIMO:
1. Confirmar con el usuario que el doble clic de la .app abre bien; si falla, mirar ~/Library/Logs/predicacion-calendar.log.
2. Que el usuario reintente generar desde imagen; confirmar reintentos/cascada de MODELOS con un 503 real (nunca probado en vivo).
3. Si el 503 persiste en todos los modelos: más backoff o agregar otro modelo a MODELOS.

CONTEXTO: modelos Gemini en cascada en extract.py (MODELOS, env GEMINI_MODEL); key en gemini_key.txt;
credentials.json, token.json y gemini_key.txt gitignored. Consent screen en producción.
Si se mueve de nuevo el proyecto: recrear venv (Python.org 3.13 por tkinter) y actualizar la ruta dentro de la .app.
Nunca agregar Co-Authored-By/atribución a Claude en commits (regla del usuario).
```
