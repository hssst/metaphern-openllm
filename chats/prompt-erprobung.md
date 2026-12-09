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

## Vollständige Eingaben und Antworten

### Durchlauf 1 – A1, Last

Eingabe:

Entscheide, ob das angegebene Wort im Satz wörtlich oder metaphorisch verwendet wird.

Antworte nur mit „wörtlich“ oder „metaphorisch“.

Satz: Nach dem Gespräch war eine Last von ihren Schultern gefallen.
Wort: Last

Modellantwort: wörtlich

### Durchlauf 2 – B1, Last

Eingabe:

Entscheide, ob das angegebene Wort im Satz wörtlich oder metaphorisch verwendet wird.

Antworte nur mit „wörtlich“ oder „metaphorisch“.

Beispiel 1:
Satz: Die Sonne erwärmt das Wasser.
Wort: erwärmt
Antwort: wörtlich

Beispiel 2:
Satz: Ihre Freundlichkeit erwärmt sein Herz.
Wort: erwärmt
Antwort: metaphorisch

Nun bearbeite diesen Satz:
Satz: Nach dem Gespräch war eine Last von ihren Schultern gefallen.
Wort: Last

Modellantwort: wörtlich

### Durchlauf 3 – A2, Last

Eingabe:

Entscheide, ob das angegebene Wort im Satz wörtlich oder metaphorisch verwendet wird.

Wörtlich: Das Wort ist in seiner direkten Bedeutung gemeint.
Metaphorisch: Das Wort wird bildlich auf etwas anderes übertragen.

Beurteile das Wort im Zusammenhang des ganzen Satzes.

Antworte nur mit „wörtlich“ oder „metaphorisch“.

Satz: Nach dem Gespräch war eine Last von ihren Schultern gefallen.
Wort: Last

Modellantwort: wörtlich

### Durchlauf 4 – B2, Last

Eingabe:

Entscheide, ob das angegebene Wort im Satz wörtlich oder metaphorisch verwendet wird.

Wörtlich: Das Wort ist in seiner direkten Bedeutung gemeint.
Metaphorisch: Das Wort wird bildlich auf etwas anderes übertragen.

Beurteile das Wort im Zusammenhang des ganzen Satzes.

Antworte nur mit „wörtlich“ oder „metaphorisch“.

Beispiel 1:
Satz: Die Sonne erwärmt das Wasser.
Wort: erwärmt
Antwort: wörtlich

Beispiel 2:
Satz: Ihre Freundlichkeit erwärmt sein Herz.
Wort: erwärmt
Antwort: metaphorisch

Nun bearbeite diesen Satz:
Satz: Nach dem Gespräch war eine Last von ihren Schultern gefallen.
Wort: Last

Modellantwort: wörtlich

### Durchlauf 5 – A2, Koffer

Eingabe:

Entscheide, ob das angegebene Wort im Satz wörtlich oder metaphorisch verwendet wird.

Wörtlich: Das Wort ist in seiner direkten Bedeutung gemeint.
Metaphorisch: Das Wort wird bildlich auf etwas anderes übertragen.

Beurteile das Wort im Zusammenhang des ganzen Satzes.

Antworte nur mit „wörtlich“ oder „metaphorisch“.

Satz: Der Koffer ist schwer.
Wort: schwer

Modellantwort: wörtlich

### Durchlauf 6 – B2, Koffer

Eingabe:

Entscheide, ob das angegebene Wort im Satz wörtlich oder metaphorisch verwendet wird.

Wörtlich: Das Wort ist in seiner direkten Bedeutung gemeint.
Metaphorisch: Das Wort wird bildlich auf etwas anderes übertragen.

Beurteile das Wort im Zusammenhang des ganzen Satzes.

Antworte nur mit „wörtlich“ oder „metaphorisch“.

Beispiel 1:
Satz: Die Sonne erwärmt das Wasser.
Wort: erwärmt
Antwort: wörtlich

Beispiel 2:
Satz: Ihre Freundlichkeit erwärmt sein Herz.
Wort: erwärmt
Antwort: metaphorisch

Nun bearbeite diesen Satz:
Satz: Der Koffer ist schwer.
Wort: schwer

Modellantwort: wörtlich

### Durchlauf 7 – A2, Entscheidung

Eingabe:

Entscheide, ob das angegebene Wort im Satz wörtlich oder metaphorisch verwendet wird.

Wörtlich: Das Wort ist in seiner direkten Bedeutung gemeint.
Metaphorisch: Das Wort wird bildlich auf etwas anderes übertragen.

Beurteile das Wort im Zusammenhang des ganzen Satzes.

Antworte nur mit „wörtlich“ oder „metaphorisch“.

Satz: Die Entscheidung ist schwer.
Wort: schwer

Modellantwort: wörtlich

### Durchlauf 8 – B2, Entscheidung

Eingabe:

Entscheide, ob das angegebene Wort im Satz wörtlich oder metaphorisch verwendet wird.

Wörtlich: Das Wort ist in seiner direkten Bedeutung gemeint.
Metaphorisch: Das Wort wird bildlich auf etwas anderes übertragen.

Beurteile das Wort im Zusammenhang des ganzen Satzes.

Antworte nur mit „wörtlich“ oder „metaphorisch“.

Beispiel 1:
Satz: Die Sonne erwärmt das Wasser.
Wort: erwärmt
Antwort: wörtlich

Beispiel 2:
Satz: Ihre Freundlichkeit erwärmt sein Herz.
Wort: erwärmt
Antwort: metaphorisch

Nun bearbeite diesen Satz:
Satz: Die Entscheidung ist schwer.
Wort: schwer

Modellantwort: wörtlich
