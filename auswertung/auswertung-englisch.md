# Auswertung der englischen Stichprobe

Testdatum: 11.12.2026
Modell: qwen2.5vl:3b über Ollama
Quelle: `chats/englisch-20261211-210928-315.zip`

## Durchführung

Die Testsätze 01–10 wurden mit zwei englischen Promptvarianten getestet, insgesamt 20 Antworten. Die Auswahl umfasst fünf wörtliche und fünf metaphorische Verwendungen und erfolgte nach Satznummer.

A2-EN enthält Definitionen ohne Beispiele. B2-EN ergänzt dieselben zwei gelösten Beispiele wie der deutsche Prompt.

Die Anweisungen wurden ins Englische übersetzt. Die Testsätze, Beispielsätze und Antwortbegriffe „wörtlich“ und „metaphorisch“ blieben deutsch.

Jeder Aufruf erfolgte ohne vorherigen Chatverlauf. Das installierte Modell und die Temperatur von 0,0001 stimmen mit dem deutschen Haupttest überein.

Alle 20 Eingaben und Antworten sind vorhanden. Die Eingaben entsprechen den gespeicherten Promptvorlagen und Testsätzen. Alle Antworten sind als abgeschlossen gespeichert und enthalten genau „wörtlich“ oder „metaphorisch“.

## Vergleich mit den deutschen Prompts

Für diesen Vergleich werden ausschließlich die deutschen Ergebnisse derselben Testsätze 01–10 verwendet.

| Variante | Insgesamt richtig | Wörtliche Fälle richtig | Metaphorische Fälle richtig |
| --- | --- | --- | --- |
| A2 – Deutsch, ohne Beispiele | 6/10 (60 %) | 5/5 (100 %) | 1/5 (20 %) |
| A2-EN – Englisch, ohne Beispiele | 5/10 (50 %) | 5/5 (100 %) | 0/5 (0 %) |
| B2 – Deutsch, mit Beispielen | 5/10 (50 %) | 5/5 (100 %) | 0/5 (0 %) |
| B2-EN – Englisch, mit Beispielen | 5/10 (50 %) | 5/5 (100 %) | 0/5 (0 %) |

Die Prozentwerte insgesamt beziehen sich auf zehn Sätze pro Variante. Die Prozentwerte je Kategorie beziehen sich auf fünf Sätze.

## Einzelne Antworten

| ID | Satz | Wort | Erwartet | A2 Deutsch | A2-EN | B2 Deutsch | B2-EN |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 01 | Die Suppe kocht im Topf. | kocht | wörtlich | wörtlich | wörtlich | wörtlich | wörtlich |
| 02 | Nach der Beleidigung kocht er vor Wut. | kocht | metaphorisch | wörtlich | wörtlich | wörtlich | wörtlich |
| 03 | Die Wurzeln des Baumes reichen tief in die Erde. | Wurzeln | wörtlich | wörtlich | wörtlich | wörtlich | wörtlich |
| 04 | Die Wurzeln des Konflikts liegen in der Vergangenheit. | Wurzeln | metaphorisch | wörtlich | wörtlich | wörtlich | wörtlich |
| 05 | Die Katze verschlingt ihr Futter. | verschlingt | wörtlich | wörtlich | wörtlich | wörtlich | wörtlich |
| 06 | Die Reparatur verschlingt unsere Ersparnisse. | verschlingt | metaphorisch | wörtlich | wörtlich | wörtlich | wörtlich |
| 07 | Die Brücke verbindet die beiden Flussufer. | Brücke | wörtlich | wörtlich | wörtlich | wörtlich | wörtlich |
| 08 | Musik bildet eine Brücke zwischen den Generationen. | Brücke | metaphorisch | metaphorisch | wörtlich | wörtlich | wörtlich |
| 09 | Die Kerze brennt auf dem Tisch. | brennt | wörtlich | wörtlich | wörtlich | wörtlich | wörtlich |
| 10 | Sie brennt für die Forschung. | brennt | metaphorisch | wörtlich | wörtlich | wörtlich | wörtlich |

## Beobachtungen

Beide englischen Varianten antworten bei allen zehn Sätzen mit „wörtlich“. Dadurch werden alle fünf wörtlichen Fälle richtig und alle fünf metaphorischen Fälle falsch eingeordnet.

Bei A2 ist Satz 08 der einzige Unterschied zwischen den Sprachen: „Brücke“ in „Musik bildet eine Brücke zwischen den Generationen.“ wird mit der deutschen Anweisung richtig als metaphorisch erkannt, mit der englischen Anweisung dagegen als wörtlich eingeordnet.

A2-EN liegt damit zehn Prozentpunkte unter A2 auf derselben Stichprobe. B2 und B2-EN liefern bei allen zehn Sätzen identische Antworten.

## Ergebnis und Grenzen

Die englischen Anweisungen verbessern die Ergebnisse in dieser Stichprobe nicht. Beide englischen Varianten erreichen mit 50 % genau das Ergebnis einer Regel, die immer „wörtlich“ ausgibt.

Untersucht wurden nur zehn Sätze mit jeweils einem Durchlauf pro Variante. Die englischen Tests fanden an einem anderen Tag statt; außerdem unterschied sich die Reihenfolge der Sätze vom deutschen Haupttest. Jeder Aufruf erfolgte jedoch ohne vorherigen Chatverlauf.

Aus dieser kleinen Stichprobe lässt sich nicht allgemein ableiten, dass deutsche Anweisungen besser sind. Die Ergebnisse beziehen sich auf das verwendete Modell, die konkreten Prompts und die ausgewählten deutschen Sätze.
