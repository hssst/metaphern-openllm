# Prompt-Erprobung und Weiterentwicklung

## Ziel

Vor der systematischen Untersuchung wurde erprobt, wie die Aufgabenstellung formuliert werden sollte, damit Mistral Small 4 zwischen wörtlicher und metaphorischer Wortverwendung unterscheidet und die Antworten einheitlich ausgegeben werden.

## 1. Erste Erprobung

Zunächst wurden zwei einfache Probetests mit jeweils einem Satz durchgeführt. Die Aufgabenstellung enthielt lediglich die Beschreibung der Klassifikationsaufgabe und die Vorgabe, ausschließlich mit „wörtlich“ oder „metaphorisch“ zu antworten.

Das Modell ordnete beide Sätze korrekt zu und hielt das gewünschte Antwortformat ein.

Die vollständigen Prompts und Modellantworten sind in [probetests.md](probetests.md) dokumentiert.

## 2. Weiterentwicklung der Aufgabenstellung

Für die Haupttests wurde der ursprüngliche Prompt erweitert, da mehrere Sätze gleichzeitig untersucht werden sollten.

| Änderung | Begründung |
| --- | --- |
| Definition der beiden Kategorien | Verdeutlichung der zugrunde liegenden Unterscheidung zwischen wörtlicher und metaphorischer Wortverwendung. |
| Anweisung zur unabhängigen Bewertung jedes Satzes | Vermeidung einer Übertragung von Entscheidungen zwischen den Testsätzen. |
| Anweisung, keine bestimmte Kategorienverteilung anzunehmen | Vermeidung von Entscheidungen anhand vermuteter Antwortmuster. |
| Ausgabe der Satznummer und Kategorie | Eindeutige Zuordnung der Antworten zu den Testsätzen. |
| Beibehaltung der vorgegebenen Reihenfolge | Erleichterung der anschließenden Auswertung. |
| Verzicht auf Begründungen | Einheitliches und übersichtliches Antwortformat. |

Diese Änderungen wurden vorgenommen, um die Aufgabenstellung zu präzisieren und die Modellantworten systematisch auswerten zu können.

## 3. Auswahl der Promptstrategien

Auf Grundlage des erweiterten Prompts wurden zwei Varianten erstellt.

### Variante A – Ohne Beispiele

Das Modell erhält die Aufgabenstellung, die Definitionen der Kategorien und die Testsätze, jedoch keine gelösten Beispiele innerhalb des jeweiligen Prompts.

Verwendeter Prompt: [prompt-ohne-beispiele.md](../prompts/prompt-ohne-beispiele.md)

### Variante B – Mit Beispielen

Der Prompt wird um zwei gelöste Beispiele ergänzt. Dafür werden die beiden Sätze aus den Probetests verwendet.

Die Beispiele sollen verdeutlichen, wie dasselbe Wort abhängig vom Kontext wörtlich oder metaphorisch verwendet werden kann.

Verwendeter Prompt: [prompt-mit-beispielen.md](../prompts/prompt-mit-beispielen.md)

Die übrigen Anweisungen, Testsätze und deren Reihenfolge bleiben unverändert. Dadurch soll der Einfluss der zusätzlichen Beispiele untersucht werden.

## 4. Englische Promptvarianten

Ergänzend wurden beide Promptstrategien mit einer englischsprachigen Aufgabenstellung durchgeführt.

Die Testsätze, Lösungsbeispiele und Antwortkategorien blieben deutsch. Für diese ergänzende Untersuchung wurde eine Teilmenge von zehn Testsätzen verwendet.

Damit soll untersucht werden, ob sich die Sprache der Aufgabenstellung auf die Klassifikationsleistung auswirkt.

Verwendete Prompts: [prompts-englisch.md](../prompts/prompts-englisch.md)

## 5. Erwartungen vor den Haupttests

Aufgrund der erfolgreichen Probetests wurde erwartet, dass Mistral Small 4 einen großen Teil der Testsätze korrekt einordnet.

Bei metaphorischen Wortverwendungen wurden mehr Schwierigkeiten erwartet als bei wörtlichen Verwendungen, insbesondere bei ungewöhnlichen oder poetischen Formulierungen.

Außerdem wurde angenommen, dass die beiden gelösten Beispiele dem Modell bei der Einordnung helfen könnten.

Diese Erwartungen werden anschließend mit den tatsächlichen Ergebnissen verglichen.

## 6. Methodische Einschränkungen

Die Probetests und Haupttests wurden innerhalb derselben Chat-Sitzung durchgeführt. Obwohl das Modell ausdrücklich angewiesen wurde, vorherige Nachrichten und Antworten nicht zu berücksichtigen, kann ein Einfluss des bisherigen Chatverlaufs nicht ausgeschlossen werden.

Die Varianten ohne Beispiele enthalten zwar keine gelösten Beispiele im jeweiligen Prompt, stellen aufgrund des gemeinsamen Chatverlaufs jedoch keine vollständig isolierten Zero-Shot-Tests dar.

Die einzelnen Änderungen der Aufgabenstellung wurden nicht separat getestet. Daher lässt sich nicht bestimmen, welchen Einfluss jede einzelne Änderung auf die Klassifikationsleistung hatte.

Die Untersuchung konzentriert sich auf den Vergleich der beiden Promptstrategien und ergänzend auf die Sprache der Aufgabenstellung.
