# Code zur Ergebnisauswertung

## Durchführung der Modelltests

Die Tests mit Mistral Small 4 wurden manuell über die Browseroberfläche von KI-connect durchgeführt. Auch die ergänzenden Tests mit ChatGPT erfolgten manuell.

Für die Datenerstellung, Promptgenerierung und Durchführung der Modellanfragen wurden keine automatisierten Skripte eingesetzt.

## Automatisierte Ergebnisauswertung

Das Python-Skript [auswerten.py](auswerten.py) dient der systematischen Auswertung der dokumentierten Modellantworten.

Es liest die erwarteten Zuordnungen aus dem Datensatz und vergleicht diese mit den tatsächlichen Modellantworten anhand der jeweiligen Satznummern.

## Eingabedateien

- [testsaetze.md](../daten/testsaetze.md): Testsätze und erwartete Zuordnungen.
- [haupttests-deutsch.md](../chats/haupttests-deutsch.md): Antworten der deutschen Mistral-Tests.
- [haupttests-englisch.md](../chats/haupttests-englisch.md): Antworten der englischen Mistral-Tests.
- [vergleich-chatgpt.md](../chats/vergleich-chatgpt.md): Antworten der ergänzenden ChatGPT-Tests.

## Funktionen des Skripts

- Einlesen der erwarteten Zuordnungen und Modellantworten.
- Prüfung auf fehlende, zusätzliche oder doppelte Satznummern.
- Prüfung der verwendeten Antwortkategorien.
- Berechnung der Gesamtgenauigkeit.
- Berechnung der Genauigkeit getrennt nach wörtlichen und metaphorischen Wortverwendungen.
- Identifikation fehlerhafter Klassifikationen.
- Vergleich der Ergebnisse anhand der gemeinsamen Testsätze 01–10.
- Erstellung von CSV-Dateien und Diagrammen.

Die Genauigkeit wird berechnet, indem die Anzahl korrekter Zuordnungen durch die Anzahl der untersuchten Fälle geteilt und mit 100 multipliziert wird.

Die Probetests und Einzelvorversuche werden nicht in die Berechnung einbezogen.

## Voraussetzungen

- Python 3
- Python-Bibliothek Matplotlib
- Vollständiges, lokal verfügbares Projektverzeichnis

Matplotlib kann mit folgendem Befehl installiert werden:

```bash
python -m pip install matplotlib
```

## Ausführung

Das Skript kann aus dem Hauptverzeichnis des Projekts gestartet werden:

```bash
python code/auswerten.py
```

Es werden keine neuen Modellanfragen durchgeführt. Die vorhandenen Datensatz- und Testprotokolldateien bleiben unverändert.

## Erzeugte Ausgabedateien

Das Skript erstellt folgende Dateien im Ordner `auswertung/`:

| Datei | Inhalt |
| --- | --- |
| `ergebnisse.csv` | Berechnete Trefferquoten aller sechs Testvarianten |
| `fehler.csv` | Übersicht der fehlerhaften Klassifikationen |
| `genauigkeit.png` | Gesamtgenauigkeit der einzelnen Testvarianten |
| `kategorien.png` | Genauigkeit nach wörtlicher und metaphorischer Wortverwendung |
| `vergleich.png` | Vergleich anhand der gemeinsamen Testsätze 01–10 |

Bei einer erneuten Ausführung werden diese Ausgabedateien neu erzeugt und gegebenenfalls überschrieben.

## Überprüfung

Das Skript wurde mit den dokumentierten Modellantworten und dem vollständigen Datensatz erfolgreich ausgeführt.

| Testvariante | Korrekte Zuordnungen | Genauigkeit |
| --- | --- | --- |
| Mistral A | 39/40 | 97,5 % |
| Mistral B | 39/40 | 97,5 % |
| Mistral A-EN | 10/10 | 100 % |
| Mistral B-EN | 10/10 | 100 % |
| ChatGPT ohne Beispiele | 10/10 | 100 % |
| ChatGPT mit Beispielen | 10/10 | 100 % |

Die berechneten Ergebnisse stimmen mit den dokumentierten Ergebnissen der Testprotokolle überein.

Die weiterführende Interpretation der Ergebnisse und die Diskussion der methodischen Einschränkungen erfolgen im Ordner [auswertung](../auswertung/).
