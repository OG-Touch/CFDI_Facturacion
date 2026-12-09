<#
  verificar-codificacion.ps1
  Revisa que las fuentes Xailer sigan en Windows-1252 con CRLF y que no se
  hayan perdido acentos (letras cambiadas por '?').

  Uso (desde la carpeta del proyecto):
    powershell -ExecutionPolicy Bypass -File herramientas\verificar-codificacion.ps1
    powershell -ExecutionPolicy Bypass -File herramientas\verificar-codificacion.ps1 -Todos

  Sin -Todos revisa solo los archivos modificados segun Git.
#>
param([switch]$Todos)

$ext = @('.prg', '.xfm', '.ch', '.xpj', '.rc')
$utf8Estricto = New-Object System.Text.UTF8Encoding($false, $true)
$cp1252 = [System.Text.Encoding]::GetEncoding(1252)
$errores = 0

if ($Todos) {
    $archivos = Get-ChildItem -Recurse -File | Where-Object { $ext -contains $_.Extension.ToLower() } | ForEach-Object { $_.FullName }
} else {
    $archivos = @(git diff --name-only HEAD 2>$null) + @(git ls-files --others --exclude-standard 2>$null) |
                Where-Object { $_ -and ($ext -contains [IO.Path]::GetExtension($_).ToLower()) -and (Test-Path $_) } |
                Sort-Object -Unique
}

foreach ($f in $archivos) {
    $bytes = [IO.File]::ReadAllBytes($f)
    $problemas = @()

    # 1. No debe ser UTF-8 (si tiene caracteres no ASCII y decodifica como UTF-8, se convirtio)
    $tieneNoAscii = $false
    foreach ($b in $bytes) { if ($b -gt 127) { $tieneNoAscii = $true; break } }
    if ($tieneNoAscii) {
        try { [void]$utf8Estricto.GetString($bytes); $problemas += "esta en UTF-8 (debe ser Windows-1252)" } catch { }
    }
    if ($bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF) {
        $problemas += "tiene BOM UTF-8"
    }

    # 2. Finales de linea: todo LF debe ir precedido de CR
    $lfSolos = 0
    for ($i = 0; $i -lt $bytes.Length; $i++) {
        if ($bytes[$i] -eq 10 -and ($i -eq 0 -or $bytes[$i-1] -ne 13)) { $lfSolos++ }
    }
    if ($lfSolos -gt 0) { $problemas += "$lfSolos lineas con LF sin CR (debe ser CRLF)" }

    # 3. Acentos perdidos: letra?letra (ej. producci?n)
    $texto = $cp1252.GetString($bytes)
    $lineas = $texto -split "`r`n"
    for ($n = 0; $n -lt $lineas.Length; $n++) {
        if ($lineas[$n] -match '[A-Za-z]\?[A-Za-z]') {
            $problemas += "linea $($n+1): posible acento perdido -> $($lineas[$n].Trim())"
        }
    }

    if ($problemas.Count -gt 0) {
        $errores++
        Write-Host "X $f" -ForegroundColor Red
        $problemas | ForEach-Object { Write-Host "    $_" -ForegroundColor Yellow }
    } else {
        Write-Host "OK $f" -ForegroundColor Green
    }
}

if (-not $archivos) { Write-Host "No hay archivos Xailer modificados." }
if ($errores -gt 0) { exit 1 } else { exit 0 }
