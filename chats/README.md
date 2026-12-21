# Testprotokolle

Dieser Ordner dokumentiert die durchgeführten Tests zur Metaphernerkennung mit Mistral Small 4 sowie den ergänzenden Vergleich mit ChatGPT.

## Übersicht

| Datei | Inhalt |
| --- | --- |
| [probetests.md](probetests.md) | Zwei erste Probetests mit Mistral Small 4 einschließlich Prompts und Modellantworten. |
| [prompt-erprobung.md](prompt-erprobung.md) | Weiterentwicklung der Prompts, Begründung der Änderungen und Erwartungen vor den Haupttests. |
| [haupttests-deutsch.md](haupttests-deutsch.md) | Deutsche Haupttests mit und ohne Beispiele mit jeweils 40 Testsätzen. |
| [haupttests-englisch.md](haupttests-englisch.md) | Englische Promptvarianten mit und ohne Beispiele mit jeweils zehn deutschen Testsätzen. |
| [vergleich-chatgpt.md](vergleich-chatgpt.md) | Ergänzende Tests mit ChatGPT und Vergleich mit Mistral Small 4. |

## Durchführung

Die Tests mit Mistral Small 4 wurden über die Browseroberfläche von KI-connect mit der Reasoning-Einstellung „Hoch“ durchgeführt.

Die vollständigen Prompts der Haupttests befinden sich im Ordner [prompts](../prompts/). Die Datengrundlage einschließlich der erwarteten Zuordnungen befindet sich im Ordner [daten](../daten/).

## Ergebnisübersicht

| Modell | Promptvariante | Korrekte Zuordnungen | Genauigkeit |
| --- | --- | --- | --- |
| Mistral Small 4 | A – Deutsch, ohne Beispiele | 39/40 | 97,5 % |
| Mistral Small 4 | B – Deutsch, mit Beispielen | 39/40 | 97,5 % |
| Mistral Small 4 | A-EN – Englisch, ohne Beispiele | 10/10 | 100 % |
| Mistral Small 4 | B-EN – Englisch, mit Beispielen | 10/10 | 100 % |
| ChatGPT | Deutsch, ohne Beispiele | 10/10 | 100 % |
| ChatGPT | Deutsch, mit Beispielen | 10/10 | 100 % |

Die Probetests und Einzelvorversuche werden nicht in die Trefferquoten der Haupttests eingerechnet.

## Methodische Hinweise

Die Tests wurden für jedes Modell innerhalb derselben jeweiligen Chat-Sitzung durchgeführt. Ein Einfluss vorheriger Nachrichten kann trotz entsprechender Anweisungen nicht ausgeschlossen werden.

Die englischen Promptvarianten und der ChatGPT-Vergleich verwenden nur die Testsätze 01–10. Für direkte Vergleiche wird daher ausschließlich diese gemeinsame Teilmenge berücksichtigt.

Die Testprotokolle enthalten die dokumentierten Prompts und Modellantworten. Besonderheiten und Einschränkungen der einzelnen Testdurchläufe werden in den jeweiligen Dateien beschrieben.
