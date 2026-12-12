# Code zur Durchführung der Tests

Die beiden PowerShell-Skripte automatisieren die Anfragen an das lokal laufende Ollama-Modell und speichern die vollständigen Eingaben und Antworten.

## Voraussetzungen

- Windows mit PowerShell
- Ollama läuft und ist unter `http://localhost:11434` erreichbar.
- Das Modell `qwen2.5vl:3b` ist lokal installiert.
- Das Repository liegt vollständig und entpackt auf dem Rechner.

Die folgenden Befehle werden im Hauptordner des Projekts ausgeführt, in dem sich `README.md`, `daten`, `prompts`, `chats` und `code` befinden.

## Deutsche Haupttests

Datei: `Start-MetaphernTests.ps1`

Das Skript liest:

- die 40 Testsätze aus `daten/testsaetze.md`
- Prompt A2 aus `prompts/prompt-ohne-beispiele-v2.md`
- Prompt B2 aus `prompts/prompt-mit-beispielen-v2.md`

Aus den Promptdateien wird ausschließlich der Abschnitt „Prompt“ verwendet.

### Dateien prüfen, ohne Tests zu starten

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File ".\code\Start-MetaphernTests.ps1"
```

### Tests ausführen

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File ".\code\Start-MetaphernTests.ps1" -Start
```

Das Skript stellt die Sätze in einer gemischten Reihenfolge zusammen. Für jeden Satz wird zuerst A2 und anschließend B2 ausgeführt.

Insgesamt entstehen 80 Antworten. Jeder Aufruf enthält nur den aktuellen Prompt und Testsatz, ohne vorherigen Chatverlauf. Erwartete Zuordnungen und Begründungen werden nicht an das Modell übermittelt.

## Englische Stichprobe

Datei: `Start-EnglischTests.ps1`

Das Skript liest:

- die Testsätze 01–10 aus den gespeicherten Laufdaten des deutschen Haupttests
- die englischen Prompts aus `prompts/prompts-englisch.md`

### Vorbereitung

Vor der Ausführung muss die Datei

`chats/lauf-20261209-151931-980.zip`

so entpackt werden, dass diese Datei vorhanden ist:

`chats/lauf-20261209-151931-980/laufdaten.json`

Ein zusätzlicher doppelter Unterordner darf dabei nicht entstehen.

Das englische Skript verwendet diesen konkreten deutschen Testlauf als Grundlage. Es prüft außerdem anhand der Modellprüfsumme, ob das installierte Modell mit dem Modell des Haupttests übereinstimmt.

### Tests ausführen

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File ".\code\Start-EnglischTests.ps1"
```

Dieser Befehl startet nach erfolgreicher Prüfung unmittelbar die Tests.

Die Sätze 01–10 werden in aufsteigender Reihenfolge getestet, jeweils zuerst mit A2-EN und anschließend mit B2-EN. Insgesamt entstehen 20 Antworten.

Jeder Aufruf erfolgt ohne vorherigen Chatverlauf.
## Gespeicherte Dateien

Jeder Testlauf erhält einen neuen Ordner mit Zeitstempel unter `chats/`.

Für jede Kombination aus Satz und Promptvariante werden zwei Dateien gespeichert:

- `*-anfrage.json`: vollständige Anfrage an Ollama
- `*-antwort.json`: vollständige Antwort von Ollama

Zusätzlich enthält `laufdaten.json` unter anderem:

- Startzeit
- Modellkennung und Modellinformationen
- Ollama-Version
- Temperatur
- Reihenfolge der Testsätze
- verwendete Promptvorlagen
- Testsätze mit erwarteten Zuordnungen und Begründungen

Beim englischen Testlauf wird außerdem die verwendete Datei `prompts-englisch.md` in den Ergebnisordner kopiert.

Bei einem Fehler wird der Lauf angehalten und eine zusätzliche Fehlerdatei gespeichert. Bereits gespeicherte Dateien bleiben erhalten.

Die beiden abgeschlossenen Testläufe sind im Repository als ZIP-Dateien unter `chats/` abgelegt.

## Hinweise zur Wiederholung

Ein erneuter Start erzeugt neue Modellantworten in einem neuen Ergebnisordner. Die dokumentierten ursprünglichen Testläufe sollen erhalten bleiben.

Für eine möglichst vergleichbare Wiederholung sind dieselben Testsätze, Promptvorlagen, Modelleinstellungen und dieselbe Modellversion zu verwenden. Identische Antworten sind dadurch nicht garantiert.

Die Skripte führen die Modellanfragen aus und speichern deren Ergebnisse. Sie berechnen keine Trefferquoten; diese werden gesondert ausgewertet.

## Auswertung der gespeicherten Antworten

Die Datei `auswerten.py` berechnet die Trefferquoten aus den gespeicherten Ollama-Testlauf-ZIPs. Sie wurde nach den Experimenten zur nachvollziehbaren Überprüfung der Ergebnisse ergänzt.

Das Skript liest die erwarteten Zuordnungen aus `laufdaten.json` und vergleicht sie mit den zugehörigen Modellantworten. Es berechnet die Trefferquoten insgesamt und getrennt nach wörtlicher und metaphorischer Verwendung.

Fehlende oder unvollständige Antworten führen zu einer Fehlermeldung. Antworten außerhalb des verlangten Formats werden gesondert gezählt und nicht als richtig gewertet.

Das Skript startet keine Modellanfragen und verändert keine Dateien. Es benötigt Python 3, aber keine zusätzlichen Bibliotheken. Die ZIP-Dateien müssen nicht entpackt werden.

Optionaler Aufruf im Hauptordner des Projekts:

```text
python code/auswerten.py chats/lauf-20261209-151931-980.zip chats/englisch-20261211-210928-315.zip
```

Die Prüfung bestätigt folgende Ergebnisse:

- A2: 26/40 richtig (65 %)
- B2: 20/40 richtig (50 %)
- A2-EN: 5/10 richtig (50 %)
- B2-EN: 5/10 richtig (50 %)
