# Wörtlich oder metaphorisch? Eine Evaluation mit Mistral Small 4

## 1. Aufgabenstellung

Im Rahmen dieses Projekts untersuche ich die Fähigkeit eines offenen Sprachmodells, zwischen wörtlichen und metaphorischen Wortverwendungen in deutschen Sätzen zu unterscheiden.

Dabei erhält das Modell jeweils einen Satz und ein darin enthaltenes Zielwort. Es soll entscheiden, ob dieses Wort im jeweiligen Kontext wörtlich oder metaphorisch verwendet wird.

### Forschungsfrage

**Wie zuverlässig erkennt ein OpenLLM wörtliche und metaphorische Wortverwendungen in deutschen Sätzen, und welchen Einfluss haben Beispiele im Prompt auf die Ergebnisse?**

Ergänzend werden zwei weitere Aspekte untersucht:

- Der Einfluss deutscher und englischer Aufgabenanweisungen auf die Klassifikationsleistung.
- Der Vergleich der Ergebnisse mit einem nicht offenen Sprachmodell.

## 2. Modellauswahl und Arbeitsumgebung

Für die Untersuchung wird das Sprachmodell Mistral Small 4 verwendet.

| Merkmal | Angabe |
| --- | --- |
| Modell | Mistral Small 4 |
| Modellkennung | Mistral-Small-4-119B-2603 |
| Entwickler | Mistral AI |
| Modellgröße | 119 Milliarden Parameter |
| Lizenz | Apache 2.0 |
| Arbeitsumgebung | KI-connect |
| Reasoning-Einstellung | Hoch |

Das Modell wurde ausgewählt, da es mehrsprachige Aufgaben unterstützt, über KI-connect zugänglich ist und sich für die Untersuchung sprachlicher Klassifikationsaufgaben eignet.

Die Modelltests wurden manuell über die Browseroberfläche durchgeführt. Für die automatisierte Berechnung und Überprüfung der Ergebnisse wurde ein Python-Skript verwendet.

Ergänzend dient ChatGPT mit der zum Testzeitpunkt angezeigten Modellbezeichnung GPT-6 Astra Mittel als nicht offenes Vergleichsmodell.

Weitere Informationen zum Modell, zur Nachrichtenstruktur und zu den verwendeten Promptstrategien befinden sich unter [Modell und Promptstruktur](prompts/modell-und-promptstruktur.md).

## 3. Datengrundlage

Der Datensatz besteht aus 40 eigens für dieses Projekt zusammengestellten deutschen Testsätzen:

- 20 wörtliche Wortverwendungen
- 20 metaphorische Wortverwendungen

Die Sätze bilden 20 Paare, in denen dasselbe Wort jeweils in einem wörtlichen und einem metaphorischen Kontext verwendet wird.

Beispiel:

| Satz | Zielwort | Erwartete Zuordnung |
| --- | --- | --- |
| Die Wurzeln des Baumes reichen tief in die Erde. | Wurzeln | wörtlich |
| Die Wurzeln des Konflikts liegen in der Vergangenheit. | Wurzeln | metaphorisch |

Durch diese Zusammenstellung soll untersucht werden, ob das Modell den jeweiligen Satzkontext berücksichtigt, anstatt ein Wort grundsätzlich einer bestimmten Kategorie zuzuordnen.

Der Datensatz enthält Substantive und Verben aus unterschiedlichen Bedeutungsbereichen sowie geläufige und ungewöhnlichere metaphorische Formulierungen.

Die gleichmäßige Verteilung beider Kategorien ermöglicht einen direkten Vergleich der Klassifikationsleistung. Eine einfache Regel, die immer dieselbe Kategorie ausgibt, würde eine Genauigkeit von 50 % erreichen.

Der vollständige Datensatz einschließlich der erwarteten Zuordnungen, Begründungen und Erläuterungen zur Datenauswahl befindet sich unter [Testsätze](daten/testsaetze.md).

## 4. Vorgehensweise

Die Untersuchung wurde in mehreren Schritten durchgeführt:

1. Auswahl des Sprachmodells und Konsultation der Modelldokumentation.
2. Zusammenstellung der Testsätze und Festlegung der erwarteten Zuordnungen.
3. Durchführung erster Probetests.
4. Weiterentwicklung der Prompts durch Definitionen, präzisere Anweisungen und ein einheitliches Antwortformat.
5. Durchführung der deutschen Haupttests mit und ohne gelöste Beispiele.
6. Ergänzende Untersuchung englischer Promptvarianten.
7. Vergleich mit ChatGPT anhand derselben zehn ausgewählten Testsätze.
8. Berechnung, Überprüfung und Interpretation der Ergebnisse.

Die ersten Probetests sowie die anschließende Weiterentwicklung und Begründung der Prompts sind separat dokumentiert:

- [Probetests](chats/probetests.md)
- [Prompt-Erprobung und Weiterentwicklung](chats/prompt-erprobung.md)

## 5. Promptstrategien und Versuchsaufbau

Für die Untersuchung werden vier Promptvarianten verwendet.

| Variante | Sprache der Aufgabenstellung | Gelöste Beispiele | Anzahl der Testsätze |
| --- | --- | --- | ---: |
| A | Deutsch | Keine | 40 |
| B | Deutsch | Zwei | 40 |
| A-EN | Englisch | Keine | 10 |
| B-EN | Englisch | Zwei | 10 |

Alle Varianten enthalten Definitionen der Kategorien „wörtlich“ und „metaphorisch“, eine Beschreibung der Aufgabe und Vorgaben zum Antwortformat.

Die Varianten B und B-EN enthalten zusätzlich zwei gelöste Beispiele. Diese Strategie wird als In-Context Learning beziehungsweise Few-Shot Prompting bezeichnet.

Die Varianten A und A-EN enthalten innerhalb der jeweiligen Eingabe keine gelösten Beispiele. Aufgrund des gemeinsamen Chatverlaufs handelt es sich jedoch nicht um vollständig isolierte Zero-Shot-Tests.

Für die englischen Varianten werden die Aufgabenanweisungen ins Englische übersetzt. Die deutschen Testsätze, Zielwörter, Beispielsätze und Antwortkategorien bleiben unverändert.

### Verwendete Prompts

- [A – Deutscher Prompt ohne Beispiele](prompts/prompt-ohne-beispiele.md)
- [B – Deutscher Prompt mit Beispielen](prompts/prompt-mit-beispielen.md)
- [A-EN und B-EN – Englische Promptvarianten](prompts/prompts-englisch.md)

## 6. Ergebnisse

### Deutsche Haupttests

| Promptvariante | Korrekte Zuordnungen | Wörtlich korrekt | Metaphorisch korrekt | Genauigkeit |
| --- | ---: | ---: | ---: | ---: |
| A – Ohne Beispiele | 39/40 | 20/20 | 19/20 | 97,5 % |
| B – Mit Beispielen | 39/40 | 20/20 | 19/20 | 97,5 % |

Beide deutschen Promptvarianten erreichen dieselbe Genauigkeit und liefern identische dokumentierte Klassifikationen.

Die zusätzlichen Lösungsbeispiele führen zu keiner beobachtbaren Verbesserung der Ergebnisse.

Der einzige Klassifikationsfehler in beiden Varianten betrifft die metaphorische Wortverwendung „Verantwortung tragen“, die vom Modell als wörtlich eingeordnet wird.

### Englische Stichprobe

Für die englischen Promptvarianten werden die Testsätze 01–10 untersucht. Auf derselben Teilmenge werden die deutschen Ergebnisse zum Vergleich herangezogen.

| Promptvariante | Korrekte Zuordnungen | Genauigkeit |
| --- | ---: | ---: |
| A – Deutsch, ohne Beispiele | 10/10 | 100 % |
| B – Deutsch, mit Beispielen | 10/10 | 100 % |
| A-EN – Englisch, ohne Beispiele | 10/10 | 100 % |
| B-EN – Englisch, mit Beispielen | 10/10 | 100 % |

Bei den zehn untersuchten Sätzen lässt sich kein Unterschied zwischen deutschen und englischen Aufgabenanweisungen feststellen.

### Ergänzender Vergleich mit ChatGPT

| Modell | Ohne Beispiele | Mit Beispielen |
| --- | ---: | ---: |
| Mistral Small 4 | 10/10 (100 %) | 10/10 (100 %) |
| ChatGPT | 10/10 (100 %) | 10/10 (100 %) |

Beide Modelle klassifizieren sämtliche gemeinsam untersuchten Testsätze korrekt.

Aufgrund der kleinen Stichprobe und der teilweise unterschiedlichen Testbedingungen kann daraus jedoch nicht auf eine allgemeine Gleichwertigkeit beider Modelle geschlossen werden.

Die vollständige Analyse einschließlich Konfusionsmatrix, Fehleranalyse, Vergleich mit den anfänglichen Erwartungen, erkennbaren Mustern und Optimierungsmöglichkeiten befindet sich unter [Ergebnisauswertung](auswertung/README.md).

## 7. Methodische Einschränkungen

Bei der Interpretation der Ergebnisse sind insbesondere folgende Aspekte zu berücksichtigen:

- Der Datensatz umfasst lediglich 40 gezielt zusammengestellte Sätze und ist nicht repräsentativ für die gesamte metaphorische Sprache.
- Die erwarteten Zuordnungen wurden nicht unabhängig durch mehrere Personen überprüft.
- Die Mistral-Tests wurden innerhalb derselben Chat-Sitzung durchgeführt. Ein Einfluss vorheriger Nachrichten kann nicht ausgeschlossen werden.
- Pro Haupttestvariante wurde ein Sammeltest durchgeführt. Die Stabilität der Ergebnisse über wiederholte Testdurchläufe wurde nicht untersucht.
- Die englische Stichprobe und der ChatGPT-Vergleich umfassen lediglich zehn Testsätze.
- Die Testbedingungen und internen Modellkonfigurationen beider Plattformen sind nicht vollständig vergleichbar.
- Untersucht wird die Klassifikation vorgegebener Zielwörter und nicht die selbstständige Erkennung von Metaphern in längeren Texten.

Weitere Erläuterungen zu den methodischen Einschränkungen befinden sich in der [Ergebnisauswertung](auswertung/README.md) und den jeweiligen Testprotokollen.

## 8. Fazit

Mistral Small 4 erreicht bei der untersuchten Klassifikationsaufgabe eine hohe Genauigkeit von 97,5 % in beiden deutschen Haupttests.

Die Ergebnisse zeigen, dass das Modell bei den ausgewählten Testsätzen überwiegend erfolgreich zwischen wörtlichen und metaphorischen Wortverwendungen unterscheidet.

Die zusätzlichen Beispiele im Prompt führen unter den gewählten Bedingungen zu keiner beobachtbaren Verbesserung. Auch bei der englischen Stichprobe und dem Vergleich mit ChatGPT lässt sich kein Leistungsunterschied feststellen.

Die wiederholte Fehlklassifikation der Formulierung „Verantwortung tragen“ weist auf eine mögliche Schwierigkeit bei einzelnen geläufigen übertragenen Wortverwendungen hin.

Aufgrund der begrenzten Datengrundlage und der methodischen Einschränkungen gelten diese Ergebnisse zunächst ausschließlich für die vorliegende Untersuchung.

## 9. Projektstruktur

| Ordner | Inhalt |
| --- | --- |
| [daten/](daten/) | Datensatz mit Testsätzen, Zielwörtern, erwarteten Zuordnungen und Begründungen |
| [prompts/](prompts/) | Modelldokumentation sowie deutsche und englische Promptvarianten |
| [chats/](chats/) | Probetests, Promptentwicklung, Modellantworten und ChatGPT-Vergleich |
| [code/](code/) | Python-Skript zur automatisierten Berechnung und Überprüfung der Ergebnisse |
| [auswertung/](auswertung/) | Vollständige Ergebnisauswertung, Konfusionsmatrix, Fehleranalyse, Vergleiche und Fazit |

Die verwendeten Prompts, dokumentierten Modellantworten und erwarteten Zuordnungen sind getrennt voneinander abgelegt. Dadurch können die Ergebnisse nachvollzogen und mithilfe des Auswertungsskripts überprüft werden.

## 10. Reproduzierbarkeit der Auswertung

Das Python-Skript [auswerten.py](code/auswerten.py) liest die dokumentierten Modellantworten und vergleicht diese mit den erwarteten Zuordnungen aus dem Datensatz.

Es berechnet die Gesamtgenauigkeit, die Genauigkeit nach Kategorien und identifiziert fehlerhafte Klassifikationen.

Das Skript führt keine neuen Modellanfragen aus. Es dient ausschließlich der Auswertung der bereits dokumentierten Antworten.

Weitere Informationen zur Funktionsweise und Ausführung befinden sich unter [Code zur Ergebnisauswertung](code/README.md).
