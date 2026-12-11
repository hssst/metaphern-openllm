$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
$api = "http://localhost:11434"

function Save-Json($path, $value) {
    $value | ConvertTo-Json -Depth 50 |
        Set-Content -LiteralPath $path -Encoding UTF8
}

$previous = Get-Content -LiteralPath (
    Join-Path $root "chats\lauf-20261209-151931-980\laufdaten.json"
) -Raw -Encoding UTF8 | ConvertFrom-Json

$promptText = Get-Content -LiteralPath (
    Join-Path $root "prompts\prompts-englisch.md"
) -Raw -Encoding UTF8

$templates = [ordered]@{}

foreach ($variant in @("A2-EN", "B2-EN")) {
    $pattern = '(?ms)^##[ \t]+' +
        [regex]::Escape($variant) +
        '[^\r\n]*\r?\n(.*?)(?=^##[ \t]|\z)'

    $match = [regex]::Match($promptText, $pattern)

    if (-not $match.Success) {
        throw "Promptabschnitt $variant wurde nicht gefunden."
    }

    $template = $match.Groups[1].Value.Trim()

    if (-not $template.Contains("[SATZ]") -or
        -not $template.Contains("[WORT]")) {
        throw "Im Prompt $variant fehlen Platzhalter."
    }

    $templates[$variant] = $template
}

$dataset = @(
    $previous.dataset |
        Where-Object { [int]$_.id -ge 1 -and [int]$_.id -le 10 } |
        Sort-Object { [int]$_.id }
)

if ($dataset.Count -ne 10) {
    throw "Es wurden nicht genau 10 Testsätze gefunden."
}

if (@($dataset.id | Select-Object -Unique).Count -ne 10) {
    throw "Die Satznummern sind nicht eindeutig."
}

$model = $previous.model
$temperature = $previous.temperature

$tags = Invoke-RestMethod -Uri "$api/api/tags"
$installed = @($tags.models | Where-Object { $_.name -eq $model })

if ($installed.Count -ne 1) {
    throw "Das Modell $model wurde nicht eindeutig gefunden."
}

$oldModel = @($previous.installed_model)[0]
if ($installed[0].digest -ne $oldModel.digest) {
    throw "Das Modell hat sich seit dem Haupttest geändert. Bitte hier stoppen."
}

$version = Invoke-RestMethod -Uri "$api/api/version"
$showBody = @{ model = $model } | ConvertTo-Json
$modelDetails = Invoke-RestMethod -Uri "$api/api/show" `
    -Method Post -ContentType "application/json" -Body $showBody

$out = Join-Path $root (
    "chats\englisch-" + (Get-Date -Format "yyyyMMdd-HHmmss-fff")
)

New-Item -ItemType Directory -Path $out | Out-Null

Copy-Item -LiteralPath (
    Join-Path $root "prompts\prompts-englisch.md"
) -Destination (Join-Path $out "prompts-englisch.md")

Save-Json (Join-Path $out "laufdaten.json") ([ordered]@{
    started = (Get-Date).ToString("o")
    model = $model
    installed_model = $installed
    ollama_version = $version
    model_details = $modelDetails
    temperature = $temperature
    source_run = "lauf-20261209-151931-980"
    selection = "Satznummern 01-10; Auswahl nach Nummer, nicht nach Ergebnis."
    sentence_order = @($dataset.id)
    prompt_templates = $templates
    dataset = $dataset
    note = "Englische Anweisungen; deutsche Sätze und Beispiele; deutsche Antwortbegriffe; jeder Aufruf ohne Chatverlauf."
})

Write-Host "Prüfung erfolgreich. Starte 20 Tests."

$count = 0

foreach ($item in $dataset) {
    foreach ($variant in @("A2-EN", "B2-EN")) {
        $count++
        $stem = "$($item.id)-$variant"

        $prompt = $templates[$variant].
            Replace("[SATZ]", $item.sentence).
            Replace("[WORT]", $item.word)

        $request = [ordered]@{
            model = $model
            stream = $false
            messages = @(
                @{
                    role = "user"
                    content = $prompt
                }
            )
            options = @{
                temperature = $temperature
            }
        }

        Save-Json (Join-Path $out "$stem-anfrage.json") $request

        Write-Host "[$count/20] Satz $($item.id), $variant ..."

        try {
            $body = $request | ConvertTo-Json -Depth 10
            $bytes = [System.Text.Encoding]::UTF8.GetBytes($body)

            $response = Invoke-RestMethod `
                -Uri "$api/api/chat" `
                -Method Post `
                -ContentType "application/json; charset=utf-8" `
                -Body $bytes `
                -TimeoutSec 1800

            Save-Json (Join-Path $out "$stem-antwort.json") $response

            if ($response.done -ne $true) {
                throw "Die Modellantwort ist nicht als abgeschlossen markiert."
            }

            Write-Host "Antwort: $($response.message.content)"
        }
        catch {
            Save-Json (Join-Path $out "$stem-fehler.json") @{
                error = $_.Exception.Message
                time = (Get-Date).ToString("o")
            }
            throw "Lauf angehalten. Bisherige Dateien bleiben gespeichert. $_"
        }
    }
}

Write-Host "Fertig: 20 Antworten gespeichert unter $out"
