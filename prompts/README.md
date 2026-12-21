# Prompts

In diesem Ordner befinden sich die für die Metaphernerkennung verwendeten Prompts sowie die Dokumentation des eingesetzten Sprachmodells.

## Übersicht

- [modell-und-promptstruktur.md](modell-und-promptstruktur.md): Beschreibung des verwendeten Sprachmodells Mistral Small 4 und der Promptstruktur.
- [prompt-ohne-beispiele.md](prompt-ohne-beispiele.md): Deutscher Prompt ohne vorgegebene Lösungsbeispiele (Zero-Shot).
- [prompt-mit-beispielen.md](prompt-mit-beispielen.md): Deutscher Prompt mit zwei vorgegebenen Lösungsbeispielen (Few-Shot).
- [prompts-englisch.md](prompts-englisch.md): Englische Varianten beider Promptstrategien mit einer Auswahl von zehn deutschen Testsätzen.

## Ziel

Untersucht wird, welchen Einfluss vorgegebene Lösungsbeispiele und die Sprache der Aufgabenstellung auf die Klassifikationsleistung des Modells haben.

Die deutschen Haupttests verwenden dieselben 40 Testsätze in derselben Reihenfolge. Für die englischen Promptvarianten wird eine Teilmenge von zehn Testsätzen verwendet. Die Testsätze und Antwortkategorien bleiben dabei deutsch.

## Promptentwicklung

Vor den Haupttests wurden zwei einfache Probetests durchgeführt. Anschließend wurde die Aufgabenstellung durch Definitionen, zusätzliche Anweisungen und ein einheitliches Antwortformat präzisiert.

Alle Tests wurden innerhalb derselben Chat-Sitzung durchgeführt. Deshalb kann ein Einfluss vorheriger Nachrichten trotz der ausdrücklichen Anweisung, diese nicht zu berücksichtigen, nicht vollständig ausgeschlossen werden.
