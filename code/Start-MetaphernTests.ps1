param([switch]$Start)

$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$model = 'qwen2.5vl:3b'
$utf8 = New-Object System.Text.UTF8Encoding($false)

function Save-Json($path, $value) {
    $json = ConvertTo-Json -InputObject $value -Depth 30
    [System.IO.File]::WriteAllText($path, $json, $utf8)
}

# Testsatz-Tabelle lesen
$dataPath = Join-Path $root 'daten\testsaetze.md'
$rows = @(
    foreach ($line in Get-Content -LiteralPath $dataPath -Encoding UTF8) {
        if ($line -match '^\s*\|\s*(\d+)\s*\|') {
            $cells = $line.Split('|')
            if ($cells.Count -ne 7) {
                throw "Unerwartetes Tabellenformat: $line"
            }
            [pscustomobject]@{
                id       = $cells[1].Trim()
                sentence = $cells[2].Trim()
                word     = $cells[3].Trim()
                expected = $cells[4].Trim()
                reason   = $cells[5].Trim()
            }
        }
    }
)

if ($rows.Count -ne 40) {
    throw "Erwartet: 40 Testsätze. Gefunden: $($rows.Count)"
}
if (@($rows.id | Select-Object -Unique).Count -ne 40) {
    throw 'Die Satz-IDs sind nicht eindeutig.'
}

# Nur den Abschnitt "Prompt" aus den beiden Dateien lesen
$templates = [ordered]@{}
$files = [ordered]@{
    A2 = 'prompt-ohne-beispiele-v2.md'
    B2 = 'prompt-mit-beispielen-v2.md'
}
foreach ($key in $files.Keys) {
    $path = Join-Path $root ("prompts\" + $files[$key])
    $text = Get-Content -LiteralPath $path -Raw -Encoding UTF8
    $match = [regex]::Match(
        $text, '(?ms)^## Prompt\s*\r?\n(.*?)(?=^## |\z)'
    )
    if (-not $match.Success) {
        throw "Abschnitt '## Prompt' fehlt in $path"
    }
    $prompt = $match.Groups[1].Value.Trim()
    if (-not ($prompt.Contains('[SATZ]') -and $prompt.Contains('[WORT]'))) {
        throw "Platzhalter fehlen in $path"
    }
    $templates[$key] = $prompt
}

Write-Host "Dateipruefung erfolgreich: 40 Saetze, Prompts A2 und B2."
if (-not $Start) {
    Write-Host "Noch keine Tests gestartet."
    return
}

# Verbindung und Modell pruefen
$tags = Invoke-RestMethod 'http://localhost:11434/api/tags'
$installed = @($tags.models | Where-Object { $_.name -eq $model })
if ($installed.Count -eq 0) { throw "Modell nicht gefunden: $model" }
$version = Invoke-RestMethod 'http://localhost:11434/api/version'
$showBody = @{model=$model} | ConvertTo-Json
$show = Invoke-RestMethod -Uri 'http://localhost:11434/api/show' `
    -Method Post -ContentType 'application/json' -Body $showBody

# Gemischte Reihenfolge; fuer beide Varianten identisch
$rng = New-Object System.Random(20261209)
$order = @($rows)
for ($i = $order.Count - 1; $i -gt 0; $i--) {
    $j = $rng.Next($i + 1)
    $tmp = $order[$i]
    $order[$i] = $order[$j]
    $order[$j] = $tmp
}

# Jeder Start bekommt einen eigenen Ordner
$runName = 'lauf-' + (Get-Date -Format 'yyyyMMdd-HHmmss-fff')
$out = Join-Path $root ("chats\" + $runName)
New-Item -ItemType Directory -Path $out | Out-Null

Save-Json (Join-Path $out 'laufdaten.json') ([ordered]@{
    started = (Get-Date).ToString('o')
    model = $model
    installed_model = $installed
    ollama_version = $version
    model_details = $show
    temperature = 0.0001
    shuffle_seed = 20261209
    sentence_order = @($order.id)
    prompt_templates = $templates
    dataset = $rows
    note = 'API-Durchlauf ohne Chatverlauf; getrennt von manuellen Probetests.'
})

$counter = 0
foreach ($row in $order) {
    foreach ($key in $templates.Keys) {
        $counter++
        $prompt = $templates[$key].Replace('[SATZ]', $row.sentence)
        $prompt = $prompt.Replace('[WORT]', $row.word)

        $request = [ordered]@{
            model = $model
            stream = $false
            messages = @(@{role='user'; content=$prompt})
            options = @{temperature=0.0001}
        }
        $stem = '{0:D2}-{1}' -f [int]$row.id, $key
        Save-Json (Join-Path $out "$stem-anfrage.json") $request

        Write-Host "[$counter/80] Satz $($row.id), $key ..."
        try {
            $body = ConvertTo-Json -InputObject $request -Depth 10
            $response = Invoke-RestMethod `
                -Uri 'http://localhost:11434/api/chat' `
                -Method Post -ContentType 'application/json; charset=utf-8' `
                -Body ([System.Text.Encoding]::UTF8.GetBytes($body)) `
                -TimeoutSec 1800

            Save-Json (Join-Path $out "$stem-antwort.json") $response
            if ($response.done -ne $true) {
                throw 'Ollama meldet keine abgeschlossene Antwort.'
            }
            Write-Host "Antwort: $($response.message.content)"
        }
        catch {
            Save-Json (Join-Path $out "$stem-fehler.json") @{
                error = $_.Exception.Message
                time = (Get-Date).ToString('o')
            }
            throw "Lauf angehalten. Bisherige Daten bleiben gespeichert. $_"
        }
    }
}

Write-Host "Fertig: 80 Antworten gespeichert unter $out"
