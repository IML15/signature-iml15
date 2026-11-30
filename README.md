# signature-iml15

Firma animada de **IML15** para la terminal: un agujero negro en ASCII que se escribe y se anima al ejecutar tus programas.

> Se instala como `signature-iml15` y se importa como `firma_iml15` (o `signature_iml15`, las dos valen).

## Instalación

**Windows** (CMD o PowerShell):

```bat
py -m pip install https://github.com/IML15/signature-iml15/archive/refs/heads/main.zip
```

**macOS / Linux**:

```bash
python3 -m pip install https://github.com/IML15/signature-iml15/archive/refs/heads/main.zip
```

No hace falta tener `git` instalado. Usar `py -m pip` / `python3 -m pip` en lugar de `pip` a secas
garantiza que se instala en el mismo Python con el que luego ejecutas tus programas.

Dentro de un entorno virtual (`.venv`, PyCharm, VS Code…) actívalo primero e instala con `python -m pip install ...`.

En un `requirements.txt`:

```text
signature-iml15 @ https://github.com/IML15/signature-iml15/archive/refs/heads/main.zip
```

## Uso

```python
from firma_iml15 import mostrar_firma      # o: from signature_iml15 import mostrar_firma

mostrar_firma(version="v1.0")
```

Desde la terminal:

```bash
python -m firma_iml15        # funciona siempre (en Windows: py -m firma_iml15)
firma-iml15                  # o signature-iml15
```

## Problemas frecuentes

| Mensaje | Solución |
|---|---|
| `No module named 'firma_iml15'` | Se instaló en otro Python. Instala con `py -m pip install ...` (Windows) o `python -m pip install ...` desde el entorno que usas. |
| `'firma-iml15' no se reconoce como un comando` (Windows) | La carpeta `Scripts` de Python no está en el PATH. Usa `py -m firma_iml15`, o reinstala Python marcando *Add python.exe to PATH*. |
| `WARNING: Package(s) not found: firma-iml15` | Para `pip` el nombre es `signature-iml15`: `pip show signature-iml15`. |
| Se ve sin colores o con símbolos raros | Usa Windows Terminal, la terminal de VS Code o la de PyCharm. |
| En la consola "Run" de PyCharm no se anima | Activa *Run → Edit Configurations → Modify options → Emulate terminal in output console*. |

Si el programa se lanza sin consola (por ejemplo con `pythonw`), la firma simplemente no se muestra.

## Actualizar

```bash
py -m pip install --upgrade --force-reinstall https://github.com/IML15/signature-iml15/archive/refs/heads/main.zip
```

(En macOS/Linux, `python3 -m pip ...`.)

## Desinstalar

```bash
py -m pip uninstall signature-iml15
```
