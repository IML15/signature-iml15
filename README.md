# signature-iml15

Firma animada de **IML15** para la terminal: un agujero negro en ASCII que se escribe y se anima al ejecutar tus programas.

## Instalación rápida

### Windows — copia y pega esta línea en PowerShell

```powershell
irm https://raw.githubusercontent.com/IML15/signature-iml15/main/instalar.ps1 | iex
```

El instalador elige solo el Python correcto (el del `.venv` si lo tienes activado), instala la firma,
comprueba que funciona y te la enseña. Si algo falla, te dice exactamente qué hacer.

### macOS / Linux

```bash
python3 -m pip install https://github.com/IML15/signature-iml15/archive/refs/heads/main.zip
```

## Uso

```python
from firma_iml15 import mostrar_firma

mostrar_firma(version="v1.0")
```

Para verla desde la terminal:

```bash
python -m firma_iml15        # en Windows sin .venv: py -m firma_iml15
```

---

## Instalación manual (opcional)

Si prefieres no usar el instalador, con el `.venv` activado:

```powershell
python -m pip install https://github.com/IML15/signature-iml15/archive/refs/heads/main.zip
```

Sin entorno virtual en Windows, cambia `python` por `py`.

### En un `requirements.txt`

> ⚠️ Esta línea va **dentro del archivo** `requirements.txt`, **no** se escribe en la terminal.

```text
signature-iml15 @ https://github.com/IML15/signature-iml15/archive/refs/heads/main.zip
```

Después: `python -m pip install -r requirements.txt`

## Nombres

| Para… | Nombre |
|---|---|
| `pip` (instalar, desinstalar, `pip show`) | `signature-iml15` |
| `import` en Python | `firma_iml15` o `signature_iml15` |
| Comando en la terminal | `firma-iml15` o `signature-iml15` |

## Problemas frecuentes

| Mensaje | Solución |
|---|---|
| `Token no reconocido` / `ParserError` en PowerShell | Has pegado la línea del `requirements.txt` en la terminal. Usa el instalador de arriba. |
| `No module named 'firma_iml15'` | Se instaló en otro Python. Vuelve a ejecutar el instalador con el `.venv` activado. |
| `'firma-iml15' no se reconoce como un comando` | La carpeta `Scripts` de Python no está en el PATH. Usa `python -m firma_iml15`. |
| Se abre la Microsoft Store al escribir `python` | Instala Python desde [python.org](https://www.python.org/downloads/) marcando *Add python.exe to PATH*. |
| `no se puede cargar ... Activate.ps1 ... ejecución de scripts está deshabilitada` | Ejecuta una vez `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned` y vuelve a activar el `.venv`. |
| Se ve sin colores o con símbolos raros | Usa Windows Terminal, la terminal de VS Code o la de PyCharm. |
| En la consola "Run" de PyCharm no se anima | Activa *Run → Edit Configurations → Modify options → Emulate terminal in output console*. |

Si el programa se lanza sin consola (por ejemplo con `pythonw`), la firma simplemente no se muestra.

## Actualizar

Windows: vuelve a ejecutar el instalador. macOS / Linux:

```bash
python3 -m pip install --upgrade --force-reinstall https://github.com/IML15/signature-iml15/archive/refs/heads/main.zip
```

## Desinstalar

```bash
python -m pip uninstall signature-iml15      # en Windows sin .venv: py -m pip uninstall signature-iml15
```
