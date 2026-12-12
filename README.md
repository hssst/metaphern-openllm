# Wörtlich oder metaphorisch? Eine Evaluation eines OpenLLMs

## Aufgabenstellung

In diesem Projekt untersuche ich, ob ein OpenLLM erkennen kann, ob ein angegebenes Wort in einem deutschen Satz wörtlich oder metaphorisch verwendet wird.

Die Forschungsfrage lautet:

Wie zuverlässig erkennt ein OpenLLM wörtliche und metaphorische Wortverwendungen in deutschen Sätzen, und welchen Einfluss haben Beispiele im Prompt auf die Ergebnisse?

Verglichen werden zwei deutsche Promptvarianten: eine mit Definitionen ohne Beispiele und eine mit denselben Definitionen und zwei gelösten Beispielen.

## Modell und Arbeitsumgebung

Verwendet wurde Qwen2.5-VL lokal über Ollama auf einem Windows-Laptop.

- Modellkennung: `qwen2.5vl:3b`
- Quantisierung: Q4_K_M
- Ollama-Version der dokumentierten Testläufe: 0.40.21
- Temperatur bei den automatisierten Tests: 0,0001

Das Modell wurde ausgewählt, weil es bereits lokal verfügbar war und Texteingaben verarbeiten kann. Dadurch konnte die Untersuchung mit der vorhandenen Arbeitsumgebung durchgeführt werden. Seine Eignung für deutsche Metaphern war Gegenstand des Experiments.

Die zusätzliche Bildverarbeitung des Modells wurde nicht verwendet. Ein Training oder Finetuning wurde nicht durchgeführt.

Die ersten Probetests wurden manuell durchgeführt. Die Haupttests und die englische Stichprobe wurden anschließend mit PowerShell-Skripten über die lokale Ollama-Schnittstelle automatisiert.

Informationen zur Modelldokumentation und den Nachrichtenrollen stehen in [Modell und Promptstruktur](prompts/modell-und-promptstruktur.md).

## Daten und Begründung der Auswahl

Der Datensatz enthält 40 eigens für das Projekt zusammengestellte deutsche Sätze: 20 mit wörtlicher und 20 mit metaphorischer Wortverwendung.

Die Sätze bilden 20 Paare. In jedem Paar wird dasselbe Zielwort einmal wörtlich und einmal metaphorisch verwendet. Beispielsweise steht „Wurzeln“ sowohl für Pflanzenteile als auch für die Ursachen eines Konflikts.

Damit prüft die Aufgabe, ob das Modell den Satzkontext berücksichtigt, statt ein Wort grundsätzlich einer Kategorie zuzuordnen.

Die Auswahl enthält Substantive und Verben sowie verschiedene Bedeutungsbereiche, etwa Natur, Gefühle, Beziehungen und wirtschaftliche Vorgänge. Neben geläufigen übertragenen Ausdrücken enthält sie ungewöhnlichere oder poetische Formulierungen.

Die gleich große Anzahl beider Kategorien erleichtert den Vergleich. Ein Modell, das immer „wörtlich“ antwortet, erreicht auf diesem Datensatz bereits 50 % richtige Antworten. Deshalb werden die Ergebnisse zusätzlich getrennt nach beiden Kategorien ausgewertet.

Für jeden Satz sind das Zielwort, die erwartete Zuordnung und eine kurze Begründung festgehalten. Erwartete Zuordnungen und Begründungen wurden bei den Ollama-Tests nicht an das Modell übermittelt.

Die Beispielsätze in den Prompts und die Sätze der vorbereitenden Erprobung gehören nicht zum Hauptdatensatz.

Die Auswahl ist klein und gezielt zusammengestellt. Sie ist keine repräsentative Stichprobe deutscher Sprache. Die Untersuchung prüft Wortverwendungen in kurzen Einzelsätzen, nicht die Erkennung aller Metaphern in längeren Texten.

Der vollständige Datensatz steht unter [Testsätze](daten/testsaetze.md).

## Durchgeführtes Vorgehen

1. Die Modelldokumentation wurde gelesen und das Modell anhand zweier Probesätze ausprobiert.
2. Die 40 Testsätze wurden mit erwarteten Zuordnungen und Begründungen vorbereitet.
3. Zwei Promptvarianten wurden erprobt und nach Fehlern um Definitionen und einen Hinweis auf den Satzkontext ergänzt.
4. Alle 40 Testsätze wurden mit den festgelegten Varianten A2 und B2 getestet, insgesamt 80 Antworten.
5. Die Testsätze 01–10 wurden zusätzlich mit englischen Anweisungen getestet, insgesamt 20 Antworten.
6. Ergänzend wurden dieselben zehn Testsätze mit ChatGPT untersucht.
7. Die Antworten wurden mit den erwarteten Zuordnungen verglichen und die Ergebnisse dokumentiert.

## Promptentwicklung

Die erste Variante A1 enthielt eine Anweisung ohne Beispiele. B1 ergänzte ein wörtliches und ein metaphorisches Beispiel.

Nachdem beide Varianten die metaphorische Verwendung von „Last“ falsch eingeordnet hatten, wurden Definitionen und der Hinweis ergänzt, das Zielwort im gesamten Satz zu beurteilen. Daraus entstanden A2 und B2.

Die gelösten Beispiele in B1 und B2 bilden die Strategie In-Context Learning: Das Modell erhält Beispiele direkt in der Eingabe, ohne dass seine Modellgewichte verändert werden.

Die zusätzlichen Definitionen und Beispiele führten bei den verwendeten Probesätzen zu keiner beobachteten Verbesserung. Die Erprobung wird getrennt von den Haupttests dokumentiert.

- [Erste Probetests](chats/probetests.md)
- [Erprobung und Änderungen](chats/prompt-erprobung.md)
- [A2 ohne Beispiele](prompts/prompt-ohne-beispiele-v2.md)
- [B2 mit Beispielen](prompts/prompt-mit-beispielen-v2.md)

## Deutsche Haupttests

Die 40 Sätze wurden in gemischter Reihenfolge vorgelegt. Für jeden Satz wurden A2 und B2 ausgeführt.

Jeder API-Aufruf enthielt ausschließlich die aktuelle Nutzereingabe mit Prompt und Testsatz, ohne vorherigen Chatverlauf. Beide Varianten verwendeten dieselben Einstellungen.

| Variante | Insgesamt richtig | Wörtliche Fälle richtig | Metaphorische Fälle richtig |
| --- | --- | --- | --- |
| A2 – ohne Beispiele | 26/40 (65 %) | 20/20 (100 %) | 6/20 (30 %) |
| B2 – mit Beispielen | 20/40 (50 %) | 20/20 (100 %) | 0/20 (0 %) |

A2 antwortete 34-mal „wörtlich“ und sechsmal „metaphorisch“. B2 antwortete bei allen 40 Sätzen „wörtlich“.

Die verwendeten Beispiele verbesserten die Ergebnisse in diesem Durchlauf nicht. Alle Fehler betrafen metaphorische Verwendungen, die als wörtlich eingeordnet wurden.

Die vollständige Tabelle und Fehlerbesprechung stehen in der [Auswertung der Haupttests](auswertung/auswertung-haupttests.md).

## Englische Stichprobe

Die Testsätze 01–10 wurden mit englischen Anweisungen ohne und mit Beispielen getestet. Testsätze, Beispielsätze und Antwortbegriffe blieben deutsch.

Beide englischen Varianten erreichten 5/10 richtige Zuordnungen und antworteten bei allen Sätzen „wörtlich“.

Auf denselben zehn Sätzen erreichten die deutschen Varianten A2 6/10 und B2 5/10 richtige Zuordnungen. Die englischen Anweisungen verbesserten die Ergebnisse dieser Stichprobe somit nicht.

- [Englische Prompts](prompts/prompts-englisch.md)
- [Auswertung der englischen Stichprobe](auswertung/auswertung-englisch.md)

## Ergänzender ChatGPT-Test

Die Testsätze 01–10 wurden zusätzlich mit ChatGPT untersucht. Die angezeigte Modellbezeichnung war „GPT-6 Astra Mittel“.

In beiden Sammeltests, ohne und mit Beispielen, stimmten alle zehn Antworten mit den erwarteten Zuordnungen überein.

Die Durchführung und vollständigen Sammelprompts sind im Testprotokoll dokumentiert. Die Ergebnisse beziehen sich auf diese kleine Auswahl.

- [ChatGPT-Testprotokoll](chats/vergleich-chatgpt.md)
- [Auswertung des ChatGPT-Tests](auswertung/vergleich-chatgpt.md)

## Projektstruktur

| Ordner | Inhalt |
| --- | --- |
| `daten/` | Testsätze, erwartete Zuordnungen und Begründungen |
| `prompts/` | Modelldokumentation und deutsche sowie englische Promptvarianten |
| `chats/` | Probetests, Prompt-Erprobung, Testlauf-ZIPs und ChatGPT-Protokoll |
| `code/` | PowerShell-Skripte zur automatisierten Durchführung |
| `auswertung/` | Ergebnistabellen, Fehlerbesprechungen und Vergleiche |

Die ZIP-Dateien unter `chats/` enthalten vollständige Eingaben, Modellantworten und Angaben zu den Testläufen. Zur Ansicht der einzelnen Dateien müssen sie heruntergeladen und entpackt werden.

## Grenzen und Projektstand

Die Ergebnisse gelten für das verwendete Modell, die konkreten Prompts und den kleinen, selbst zusammengestellten Datensatz. Die erwarteten Zuordnungen bilden die Bewertungsgrundlage des Projekts. Geläufige übertragene Bedeutungen können je nach Metapherndefinition unterschiedlich bewertet werden.

Pro Testsatz und Variante wurde jeweils eine Antwort erhoben. Die Untersuchung erlaubt keine allgemeine Aussage über die Fähigkeiten aller offenen oder nicht offenen Sprachmodelle.

Die Tests und ihre einzelnen Auswertungen sind abgeschlossen. Der persönliche Erwartungsvergleich, das abschließende Gesamtfazit und die Präsentation werden noch ergänzt.
