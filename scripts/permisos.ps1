# Windows: agrega a ~/.claude/settings.json dos reglas de SOLO LECTURA para thw (su carpeta y su plugin).
# No da permiso de escribir ni de correr nada. Respaldo previo: settings.json.antes-de-thw
# Si el archivo no es JSON valido, no lo cambia. Compatible con PowerShell 5.1 (archivo en ASCII).
$ErrorActionPreference = 'Stop'
$utf8 = New-Object System.Text.UTF8Encoding $false
$dir = Join-Path $HOME '.claude'
$S = Join-Path $dir 'settings.json'
$reglas = @('Read(~/thw/**)', 'Read(~/.claude/plugins/cache/helix-spark/**)')
try {
  $o = $null
  if (Test-Path -LiteralPath $S) {
    $t = [IO.File]::ReadAllText($S, $utf8).TrimStart([char]0xFEFF)
    if ($t.Trim()) { $o = $t | ConvertFrom-Json }
  }
  if ($null -eq $o) { $o = New-Object PSObject }
  if (-not ($o -is [PSCustomObject])) { throw 'settings.json no es un objeto' }
  if (-not $o.PSObject.Properties['permissions']) { $o | Add-Member -NotePropertyName permissions -NotePropertyValue (New-Object PSObject) }
  $p = $o.permissions
  if (-not $p.PSObject.Properties['allow']) { $p | Add-Member -NotePropertyName allow -NotePropertyValue @() }
  $a = @($p.allow)
  $nuevas = @($reglas | Where-Object { $a -notcontains $_ })
  if ($nuevas.Count -eq 0) { 'permisos: ya estaban'; exit 0 }
  $p.allow = @($a + $nuevas)
  $json = ConvertTo-Json -InputObject $o -Depth 64
  $null = $json | ConvertFrom-Json
  if (-not (Test-Path -LiteralPath $dir)) { $null = New-Item -ItemType Directory -Path $dir }
  if (Test-Path -LiteralPath $S) { Copy-Item -LiteralPath $S -Destination ($S + '.antes-de-thw') -Force }
  $tmp = $S + '.thw-tmp'
  [IO.File]::WriteAllText($tmp, $json + "`n", $utf8)
  Move-Item -LiteralPath $tmp -Destination $S -Force
  'permisos: listo, thw ya puede leer su carpeta sin preguntar'
} catch {
  'permisos: no pude agregar las reglas; tu settings.json quedo igual. thw funciona, solo pedira permiso para leer su carpeta.'
}
exit 0
