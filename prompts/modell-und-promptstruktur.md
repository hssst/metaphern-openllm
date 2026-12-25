# Modell und Promptstruktur

## Verwendetes Sprachmodell

- Modell: Mistral Small 4 (Mistral-Small-4-119B-2603)
- Entwickler: Mistral AI
- Modellgröße: 119 Milliarden Parameter
- Lizenz: Apache 2.0
- Zugang: KI-connect über die Browseroberfläche
- Reasoning-Einstellung: Hoch

Das Modell wurde ausgewählt, da es mehrsprachige Aufgaben unterstützt, über KI-connect zugänglich ist und sich für die Untersuchung sprachlicher Klassifikationsaufgaben eignet.

## Promptstruktur des Modells

Die Modelldokumentation unterscheidet verschiedene Nachrichtenrollen:

- System: Übergeordnete Anweisungen zum Verhalten des Modells.
- User: Aufgabenstellung und Eingaben der Nutzerin bzw. des Nutzers.
- Assistant: Vom Modell erzeugte Antworten.

Da die Untersuchung über die Browseroberfläche von KI-connect durchgeführt wurde, wurden die Prompts als gewöhnliche Nutzernachrichten eingegeben.

## Aufbau der verwendeten Prompts

Die Prompts der Haupttests enthalten folgende Bestandteile:

1. Anweisung, vorherige Nachrichten nicht zu berücksichtigen.
2. Beschreibung der Klassifikationsaufgabe.
3. Definition der Kategorien „wörtlich“ und „metaphorisch“.
4. Vorgaben zum Antwortformat.
5. Gegebenenfalls zwei gelöste Beispiele.
6. Testsätze mit den jeweils zu untersuchenden Wörtern.

## Promptstrategien

| Variante | Sprache der Aufgabenstellung | Lösungsbeispiele | Testsätze |
|---|---|---|---:|
| A | Deutsch | Keine | 40 |
| B | Deutsch | Zwei | 40 |
| A-EN | Englisch | Keine | 10 |
| B-EN | Englisch | Zwei | 10 |

Bei den Varianten A und A-EN enthält der jeweilige Prompt keine gelösten Beispiele. Bei den Varianten B und B-EN werden zwei gelöste Beispiele vorgegeben.

Die Testsätze und Antwortkategorien bleiben bei allen Varianten deutsch.
