# NEXT_TASK — Prompt para la próxima sesión

Última actualización: 2026-10-03

```
Proyecto: ~/Projects/predicacion-calendar (Python; remoto origin GitHub público, push solo si el usuario lo pide).
Sincroniza el cuadro de salidas de predicación (foto -> Gemini -> texto -> Google Calendar "Predicacion - Congre Media Agua").

ESTADO: funciona end-to-end. Correr: ./venv/bin/python gui.py (o abrir.command); consola: sync.py <archivo.txt>.
Tests: ./venv/bin/python -m py_compile *.py && ./venv/bin/python test_parse.py (7 ok).

COMPLETADO (2026-10-03): la GUI fallaba con AttributeError 'ServerError' object has no attribute 'status_code'
al reintentar un 503 de Gemini (gemini-3.6-flash, alta demanda). El SDK google-genai usa .code; corregido en
extract.py (404, 429 y mensaje del 503). No probado en vivo contra la API.

PRÓXIMO:
1. Que el usuario reintente generar desde imagen en la GUI; confirmar que los reintentos/cascada de MODELOS funcionan con un 503 real.
2. Si el 503 persiste en todos los modelos, considerar más espera/backoff o agregar otro modelo a MODELOS.

CONTEXTO: modelos Gemini en cascada en extract.py (MODELOS, env GEMINI_MODEL); key en gemini_key.txt;
credentials.json, token.json y gemini_key.txt están gitignored. Consent screen en producción (token ya no vence a los 7 días).
Nunca agregar Co-Authored-By/atribución a Claude en commits (regla del usuario).
```
