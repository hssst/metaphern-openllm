# Ergänzender Vergleich mit ChatGPT

## Ziel und Grundlage

Ergänzend zum lokalen Modell qwen2.5vl:3b wurden die Testsätze 01–10 mit ChatGPT untersucht.

Die angezeigte Modellbezeichnung war „GPT-6 Astra Mittel“. Der Test fand am 11.12.2026 statt.

Die Prompts, Antworten und Durchführung sind unter `chats/vergleich-chatgpt.md` dokumentiert. Die folgenden Ergebnisse beziehen sich auf die beiden Sammeltests. Die vier vorherigen Einzeltests werden nicht mitgezählt.

## Ergebnisse auf denselben zehn Testsätzen

Die Auswahl umfasst fünf wörtliche und fünf metaphorische Verwendungen. Bewertet wurde die Übereinstimmung mit den vorab festgelegten Zuordnungen.

| Modell und Variante | Insgesamt richtig | Wörtliche Fälle richtig | Metaphorische Fälle richtig |
| --- | --- | --- | --- |
| Qwen – A2 ohne Beispiele | 6/10 (60 %) | 5/5 (100 %) | 1/5 (20 %) |
| Qwen – B2 mit Beispielen | 5/10 (50 %) | 5/5 (100 %) | 0/5 (0 %) |
| ChatGPT – Sammelprompt ohne Beispiele | 10/10 (100 %) | 5/5 (100 %) | 5/5 (100 %) |
| ChatGPT – Sammelprompt mit Beispielen | 10/10 (100 %) | 5/5 (100 %) | 5/5 (100 %) |

Für Qwen werden ausschließlich die Ergebnisse der Testsätze 01–10 aus dem deutschen Haupttest berücksichtigt.

Die Prozentwerte insgesamt beziehen sich auf zehn Sätze pro Variante. Die Prozentwerte je Kategorie beziehen sich auf fünf Sätze.

## Einzelne Antworten von ChatGPT

| ID | Satz | Wort | Erwartet | Ohne Beispiele | Mit Beispielen |
| --- | --- | --- | --- | --- | --- |
| 01 | Die Suppe kocht im Topf. | kocht | wörtlich | wörtlich | wörtlich |
| 02 | Nach der Beleidigung kocht er vor Wut. | kocht | metaphorisch | metaphorisch | metaphorisch |
| 03 | Die Wurzeln des Baumes reichen tief in die Erde. | Wurzeln | wörtlich | wörtlich | wörtlich |
| 04 | Die Wurzeln des Konflikts liegen in der Vergangenheit. | Wurzeln | metaphorisch | metaphorisch | metaphorisch |
| 05 | Die Katze verschlingt ihr Futter. | verschlingt | wörtlich | wörtlich | wörtlich |
| 06 | Die Reparatur verschlingt unsere Ersparnisse. | verschlingt | metaphorisch | metaphorisch | metaphorisch |
| 07 | Die Brücke verbindet die beiden Flussufer. | Brücke | wörtlich | wörtlich | wörtlich |
| 08 | Musik bildet eine Brücke zwischen den Generationen. | Brücke | metaphorisch | metaphorisch | metaphorisch |
| 09 | Die Kerze brennt auf dem Tisch. | brennt | wörtlich | wörtlich | wörtlich |
| 10 | Sie brennt für die Forschung. | brennt | metaphorisch | metaphorisch | metaphorisch |

## Beobachtungen

Bei ChatGPT stimmen in beiden Sammeltests alle zehn Antworten mit den erwarteten Zuordnungen überein. Das verlangte Antwortformat wird eingehalten. Es gibt keine fehlenden oder uneindeutigen Antworten.

Qwen ordnet alle fünf wörtlichen Fälle richtig ein. Von den fünf metaphorischen Fällen erkennt Qwen ohne Beispiele einen und mit Beispielen keinen.

Beispielsweise wird „kocht“ in „Nach der Beleidigung kocht er vor Wut.“ von ChatGPT in beiden Sammeltests als metaphorisch eingeordnet. Qwen antwortet bei diesem Satz mit beiden deutschen Promptvarianten „wörtlich“.

Auch „Wurzeln“ in „Die Wurzeln des Konflikts liegen in der Vergangenheit.“ wird von ChatGPT in beiden Sammeltests entsprechend der erwarteten Zuordnung als metaphorisch eingeordnet. Qwen antwortet in beiden Varianten „wörtlich“.

Zwischen den beiden ChatGPT-Sammeltests ist kein Unterschied in der Trefferquote zu beobachten.

## Einordnung

Bei den zehn ausgewählten Testsätzen stimmen die Antworten von ChatGPT in beiden Sammeltests vollständig mit den erwarteten Zuordnungen überein.

Die Ergebnisse beziehen sich ausschließlich auf diese kleine Stichprobe.
