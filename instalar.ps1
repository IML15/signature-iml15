# Instalador de signature-iml15 para Windows.
# Uso (copiar y pegar en PowerShell):
#   irm https://raw.githubusercontent.com/IML15/signature-iml15/main/instalar.ps1 | iex

$ErrorActionPreference = "Continue"
$URL = "https://github.com/IML15/signature-iml15/archive/refs/heads/main.zip"

function Fallo($mensaje) {
    Write-Host ""
    Write-Host "[X] $mensaje" -ForegroundColor Red
    Write-Host ""
    return
}

function Instalar-FirmaIML15 {
    Write-Host ""
    Write-Host "== Instalando la firma de IML15 ==" -ForegroundColor Yellow

    # 1) Elegir el Python correcto
    $python = $null
    $args0 = @()
    if ($env:VIRTUAL_ENV -and (Test-Path "$env:VIRTUAL_ENV\Scripts\python.exe")) {
        $python = "$env:VIRTUAL_ENV\Scripts\python.exe"
        Write-Host "Entorno virtual activo: $env:VIRTUAL_ENV"
    }
    elseif (Get-Command py -ErrorAction SilentlyContinue) {
        $python = "py"
        $args0 = @("-3")
    }
    elseif (Get-Command python -ErrorAction SilentlyContinue) {
        $python = "python"
    }

    if (-not $python) {
        Fallo "No se ha encontrado Python. Instalalo desde https://www.python.org/downloads/ marcando 'Add python.exe to PATH' y vuelve a ejecutar este comando."
        return
    }

    # Evita el falso 'python' de la Microsoft Store, que abre la tienda en vez de ejecutarse
    $ruta = & $python @args0 -c "import sys; print(sys.executable)" 2>$null
    if ($LASTEXITCODE -ne 0 -or -not $ruta) {
        Fallo "Python no responde. Si se abre la Microsoft Store, instala Python desde https://www.python.org/downloads/ (marcando 'Add python.exe to PATH')."
        return
    }
    Write-Host "Usando Python: $ruta"

    $ok = & $python @args0 -c "import sys; print(1 if sys.version_info >= (3, 8) else 0)"
    if ($ok -ne "1") {
        Fallo "Hace falta Python 3.8 o superior."
        return
    }

    # 2) Instalar (siempre con 'python -m pip' para que vaya al Python elegido)
    Write-Host "Descargando e instalando..."
    & $python @args0 -m pip install --upgrade --force-reinstall --quiet --disable-pip-version-check $URL
    if ($LASTEXITCODE -ne 0) {
        Fallo "pip no ha podido instalar el paquete. Revisa tu conexion a internet y vuelve a intentarlo."
        return
    }

    # 3) Comprobar que se importa
    & $python @args0 -c "import firma_iml15" 2>$null
    if ($LASTEXITCODE -ne 0) {
        Fallo "La instalacion termino pero no se puede importar firma_iml15."
        return
    }

    Write-Host ""
    Write-Host "[OK] Instalado correctamente." -ForegroundColor Green
    Write-Host ""
    & $python @args0 -m firma_iml15
    Write-Host ""
    Write-Host "Para usarla en tu codigo:" -ForegroundColor Yellow
    Write-Host "    from firma_iml15 import mostrar_firma"
    Write-Host "    mostrar_firma(version='v1.0')"
    Write-Host ""
    if ($python -eq "py") {
        Write-Host "Para verla desde la terminal:  py -m firma_iml15"
    } else {
        Write-Host "Para verla desde la terminal:  python -m firma_iml15"
    }
    Write-Host ""
}

Instalar-FirmaIML15
