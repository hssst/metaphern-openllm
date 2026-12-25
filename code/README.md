# Code zur Ergebnisauswertung

## Warum wurde Python verwendet?

Die Modelltests wurden manuell über KI-connect und ChatGPT durchgeführt. Python wurde lediglich verwendet, um die erhaltenen Modellantworten auszuwerten und die berechneten Ergebnisse zu überprüfen.

## Was macht das Skript?

Das Python-Skript [auswerten.py](auswerten.py) vergleicht die Modellantworten mit den erwarteten Zuordnungen aus dem Datensatz.

Beispiel:

| Satznummer | Erwartete Zuordnung | Modellantwort | Ergebnis |
| --- | --- | --- | --- |
| 19 | wörtlich | wörtlich | richtig |
| 20 | metaphorisch | wörtlich | falsch |

Das Skript führt diesen Vergleich für alle dokumentierten Haupttests durch und berechnet:

- Anzahl richtiger und falscher Antworten
- Gesamtgenauigkeit
- Genauigkeit bei wörtlichen und metaphorischen Wortverwendungen
- Ergebnisse für die gemeinsamen zehn Testsätze

Außerdem erstellt das Skript Tabellen im CSV-Format und Diagramme.

## Welche Dateien werden verwendet?

- [Datensatz mit erwarteten Zuordnungen](../daten/testsaetze.md)
- [Deutsche Mistral-Tests](../chats/haupttests-deutsch.md)
- [Englische Mistral-Tests](../chats/haupttests-englisch.md)
- [ChatGPT-Tests](../chats/vergleich-chatgpt.md)

## Wie wird das Skript ausgeführt?

Voraussetzung ist eine Python-Installation mit der Bibliothek Matplotlib.

Installation der benötigten Bibliothek:

```bash
python -m pip install matplotlib
```

Ausführung im Hauptverzeichnis des Projekts:

```bash
python code/auswerten.py
```

Das Skript erstellt seine Ausgabedateien automatisch im Ordner `auswertung/`.

## Ergebnisse

Das Skript wurde erfolgreich ausgeführt. Die berechneten Trefferquoten stimmen mit den dokumentierten Ergebnissen überein.

Die vollständigen Ergebnisse und ihre wissenschaftliche Interpretation befinden sich in der [Ergebnisauswertung](../auswertung/README.md). Deshalb werden die zusätzlich erzeugten CSV-Dateien und Diagramme nicht separat im Repository hinterlegt.

Das Skript dient ausschließlich der Auswertung und führt keine neuen Modelltests durch.
