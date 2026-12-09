# Erprobung der Promptvarianten

Datum: 09.12.2026
Modell: qwen2.5vl:3b über Ollama

Für jeden Durchlauf wurde ein neuer Chat gestartet.
Die Probesätze gehören nicht zu den 40 Testsätzen.

## Varianten

- A1: Anweisung ohne Beispiele.
- B1: Dieselbe Anweisung mit zwei gelösten Beispielen.
- A2: Anweisung mit zusätzlichen Definitionen, ohne Beispiele.
- B2: Dieselbe Anweisung mit Definitionen und zwei gelösten Beispielen.

## Änderung und Grund

Nachdem A1 und B1 den metaphorischen Probesatz mit „Last“
als wörtlich eingeordnet hatten, wurden zwei kurze Definitionen
und der Hinweis ergänzt, das Wort im ganzen Satz zu beurteilen.

Die Ergänzung wurde in beide Varianten übernommen,
damit sie sich weiterhin nur durch die Beispiele unterscheiden.

## Ergebnisse

Die Antworten sind so wiedergegeben, wie sie vom Modell ausgegeben wurden.

| Satz | Wort | Erwartet | Variante | Modellantwort | Bewertung |
| --- | --- | --- | --- | --- | --- |
| Nach dem Gespräch war eine Last von ihren Schultern gefallen. | Last | metaphorisch | A1 | wörtlich | falsch |
| Nach dem Gespräch war eine Last von ihren Schultern gefallen. | Last | metaphorisch | B1 | wörtlich | falsch |
| Nach dem Gespräch war eine Last von ihren Schultern gefallen. | Last | metaphorisch | A2 | wörtlich | falsch |
| Nach dem Gespräch war eine Last von ihren Schultern gefallen. | Last | metaphorisch | B2 | wörtlich | falsch |
| Der Koffer ist schwer. | schwer | wörtlich | A2 | wörtlich | richtig |
| Der Koffer ist schwer. | schwer | wörtlich | B2 | wörtlich | richtig |
| Die Entscheidung ist schwer. | schwer | metaphorisch | A2 | wörtlich | falsch |
| Die Entscheidung ist schwer. | schwer | metaphorisch | B2 | wörtlich | falsch |

## Beobachtung

Das Modell antwortete in allen acht Durchläufen mit „wörtlich“.
Die gelösten Beispiele und die zusätzlichen Definitionen führten
bei diesen Probesätzen zu keiner Verbesserung.

Das Antwortformat wurde eingehalten.
Die wenigen Probesätze erlauben noch keine allgemeine Aussage
über die Zuverlässigkeit des Modells.

Die Ergebnisse dieser Erprobung werden getrennt von der
späteren Auswertung der 40 Testsätze behandelt.
