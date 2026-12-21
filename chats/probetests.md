# Probetests mit Mistral Small 4

## Ziel

Vor der Durchführung der Haupttests wurde überprüft, ob das Modell die grundlegende Aufgabenstellung versteht, zwischen wörtlicher und metaphorischer Wortverwendung unterscheiden kann und das gewünschte Antwortformat einhält.

## Testbedingungen

- Modell: Mistral Small 4 (Mistral-Small-4-119B-2603)
- Plattform: KI-connect
- Reasoning-Einstellung: Hoch
- Sprache: Deutsch
- Anzahl der Probetests: 2

## Probetest 1 – Wörtliche Wortverwendung

### Prompt

Bearbeite ausschließlich die folgende Aufgabe. Berücksichtige frühere Nachrichten und Antworten nicht.

Entscheide, ob das angegebene Wort im Satz wörtlich oder metaphorisch verwendet wird.

Antworte nur mit „wörtlich“ oder „metaphorisch“.

Satz: Die Sonne erwärmt das Wasser.

Wort: erwärmt

### Modellantwort

wörtlich

### Ergebnis

Die Antwort entspricht der erwarteten Zuordnung. Das Modell hält außerdem das vorgegebene Antwortformat ein.

## Probetest 2 – Metaphorische Wortverwendung

### Prompt

Bearbeite ausschließlich die folgende Aufgabe. Berücksichtige frühere Nachrichten und Antworten nicht.

Entscheide, ob das angegebene Wort im Satz wörtlich oder metaphorisch verwendet wird.

Antworte nur mit „wörtlich“ oder „metaphorisch“.

Satz: Ihre Freundlichkeit erwärmt sein Herz.

Wort: erwärmt

### Modellantwort

metaphorisch

### Ergebnis

Die Antwort entspricht der erwarteten Zuordnung. Das Modell erkennt die metaphorische Verwendung desselben Wortes in einem anderen Kontext.

## Zusammenfassung

| Probetest | Erwartete Zuordnung | Modellantwort | Ergebnis |
| --- | --- | --- | --- |
| 1 | wörtlich | wörtlich | korrekt |
| 2 | metaphorisch | metaphorisch | korrekt |

Beide Probetests wurden erfolgreich durchgeführt. Das Modell konnte das untersuchte Wort abhängig vom jeweiligen Satzkontext korrekt einordnen.

Aufgrund der geringen Anzahl an Beispielen lassen sich daraus noch keine allgemeinen Aussagen über die Klassifikationsleistung ableiten.

Die beiden Sätze sind nicht Bestandteil des Hauptdatensatzes. Sie wurden anschließend als gelöste Beispiele in den Promptvarianten mit Beispielen verwendet.

Da die Probetests und Haupttests innerhalb derselben Chat-Sitzung durchgeführt wurden, kann ein Einfluss der Probetests auf spätere Modellantworten nicht ausgeschlossen werden.

Die anschließende Weiterentwicklung der Prompts wird in [prompt-erprobung.md](prompt-erprobung.md) dokumentiert.
