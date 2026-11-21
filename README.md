# metaphern-openllm
Evaluation eines OpenLLMs zur Unterscheidung wörtlicher und metaphorischer Wortverwendungen in deutschen Sätzen.
# Wörtlich oder metaphorisch? Eine Evaluation eines OpenLLMs

## Aufgabenstellung

In diesem Projekt untersuche ich, ob ein OpenLLM unterscheiden kann,
ob ein markiertes Wort in einem deutschen Satz wörtlich oder
metaphorisch verwendet wird. Dabei vergleiche ich zwei Promptvarianten:
eine Anweisung ohne Beispiele und dieselbe Anweisung mit Beispielen.

Die Forschungsfrage lautet:
Wie zuverlässig erkennt ein OpenLLM wörtliche und metaphorische
Wortverwendungen in deutschen Sätzen, und welchen Einfluss haben
Beispiele im Prompt auf die Ergebnisse?

## Modell und Arbeitsumgebung

Geplant ist die lokale Nutzung von Qwen2.5-VL über Ollama auf meinem
Laptop. Die installierte Modellkennung lautet `qwen2.5vl:3b`,
die Quantisierung Q4_K_M.

Das Modell wurde ausgewählt, weil es bereits lokal verfügbar ist
und Texteingaben verarbeiten kann. Dadurch lässt sich das Experiment
mit der vorhandenen Arbeitsumgebung durchführen. Seine Eignung für
die Erkennung deutscher Metaphern wird im Projekt untersucht.
Die zusätzliche Bildverarbeitung des Modells wird nicht verwendet.

## Geplante Daten

Vorgesehen sind 40 selbst zusammengestellte deutsche Sätze:
20 mit wörtlicher und 20 mit metaphorischer Wortverwendung.

Für jeden Satz werden das untersuchte Wort, die erwartete Zuordnung
und eine kurze Begründung dokumentiert. Beispielsweise wird „steinig“
in „Die Wanderer gehen über einen steinigen Weg“ wörtlich verwendet,
in „Bis zum Abschluss war es ein steiniger Weg“ metaphorisch.

Die Zuordnungen werden vor dem Experiment überprüft. Die Auswahl
soll unterschiedliche Wörter und Kontexte enthalten. Unklare Fälle
werden bei der Vorbereitung geprüft und gegebenenfalls überarbeitet.

Die Ergebnisse beziehen sich auf diesen kleinen Testdatensatz und
lassen sich nicht auf metaphorische Sprache insgesamt übertragen.

## Geplante Vorgehensweise

1. Die Modelldokumentation lesen, das Modell ausprobieren und 40 Testsätze mit begründeten Zuordnungen vorbereiten.
2. Zwei deutsche Prompts erstellen und erproben: einen ohne Beispiele und einen mit gelösten Beispielen, die nicht zu den Testsätzen gehören.
3. Jeden Testsatz mit beiden Prompts jeweils in einem neuen Chat bei gleichen Einstellungen testen.
4. Einige Testsätze zusätzlich mit englischen Prompts und einem nicht offenen LLM untersuchen.
5. Die Prompts, ihre Änderungen samt Gründen und die vollständigen Modellantworten dokumentieren.
6. Richtige Zuordnungen zählen, Ergebnisse vergleichen und typische Fehler sowie Unterschiede zu meinen Erwartungen besprechen.
7. Die Ergebnisse und Grenzen auf GitHub dokumentieren und für die Präsentation aufbereiten.
   
## Geplante Projektstruktur

| Ordner | Inhalt |
| --- | --- |
| `daten/` | Testsätze mit erwarteten Zuordnungen, Begründungen und Herkunft |
| `prompts/` | Verwendete Prompts |
| `chats/` | Vollständige Eingaben und Antworten des Modells |
| `code/` | Falls benötigt: Code zur Durchführung oder Auswertung |
| `auswertung/` | Ergebnisse, Vergleiche und besprochene Fehler |

