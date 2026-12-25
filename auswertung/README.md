# Ergebnisauswertung

## 1. Ziel der Untersuchung

Ziel dieser Untersuchung ist es, die Fähigkeit von Mistral Small 4 zur Unterscheidung wörtlicher und metaphorischer Wortverwendungen in deutschen Sätzen zu evaluieren.

Die zentrale Forschungsfrage lautet:

**Wie zuverlässig erkennt ein OpenLLM wörtliche und metaphorische Wortverwendungen in deutschen Sätzen, und welchen Einfluss haben Beispiele im Prompt auf die Ergebnisse?**

Ergänzend wird untersucht, ob die Sprache der Aufgabenstellung einen Einfluss auf die Klassifikationsleistung hat und wie sich die Ergebnisse gegenüber einem nicht offenen Sprachmodell verhalten.

## 2. Grundlage und Vorgehen der Auswertung

Die Grundlage der Untersuchung bilden 40 deutsche Testsätze mit vorab festgelegten Zuordnungen:

- 20 wörtliche Wortverwendungen
- 20 metaphorische Wortverwendungen

Für die deutschen Haupttests werden alle 40 Testsätze verwendet. Die englischen Promptvarianten und der ergänzende ChatGPT-Vergleich verwenden die Testsätze 01–10.

Die Modellantworten werden anhand der Satznummern mit den erwarteten Zuordnungen verglichen. Eine Antwort gilt als korrekt, wenn sie mit der erwarteten Kategorie übereinstimmt.

Die Genauigkeit berechnet sich wie folgt:

**Genauigkeit = Anzahl korrekter Zuordnungen / Anzahl untersuchter Fälle × 100**

Zusätzlich wird die Genauigkeit getrennt nach wörtlichen und metaphorischen Wortverwendungen berechnet.

Die Berechnung und Überprüfung der Ergebnisse erfolgte mithilfe des Python-Skripts [auswerten.py](../code/auswerten.py).

Die Probetests und Einzelvorversuche werden nicht in die Trefferquoten eingerechnet.

## 3. Gesamtübersicht der Ergebnisse

| Modell | Promptvariante | Korrekt | Falsch | Genauigkeit |
| --- | --- | ---: | ---: | ---: |
| Mistral Small 4 | A – Deutsch, ohne Beispiele | 39/40 | 1 | 97,5 % |
| Mistral Small 4 | B – Deutsch, mit Beispielen | 39/40 | 1 | 97,5 % |
| Mistral Small 4 | A-EN – Englisch, ohne Beispiele | 10/10 | 0 | 100 % |
| Mistral Small 4 | B-EN – Englisch, mit Beispielen | 10/10 | 0 | 100 % |
| ChatGPT | Deutsch, ohne Beispiele | 10/10 | 0 | 100 % |
| ChatGPT | Deutsch, mit Beispielen | 10/10 | 0 | 100 % |

Die deutschen Haupttests und die ergänzenden Stichproben unterscheiden sich im Umfang. Für direkte Vergleiche zwischen Promptsprachen beziehungsweise Modellen werden deshalb ausschließlich die gemeinsamen Testsätze 01–10 berücksichtigt.

## 4. Auswertung der deutschen Haupttests

### 4.1 Einfluss gelöster Beispiele

Die beiden deutschen Promptvarianten unterscheiden sich darin, ob zwei gelöste Beispiele im jeweiligen Prompt enthalten sind.

| Kriterium | A – Ohne Beispiele | B – Mit Beispielen |
| --- | ---: | ---: |
| Anzahl der Testsätze | 40 | 40 |
| Korrekte Zuordnungen | 39 | 39 |
| Fehlerhafte Zuordnungen | 1 | 1 |
| Gesamtgenauigkeit | 97,5 % | 97,5 % |
| Wörtliche Fälle korrekt | 20/20 | 20/20 |
| Metaphorische Fälle korrekt | 19/20 | 19/20 |

```mermaid
xychart-beta
    title "Genauigkeit der deutschen Haupttests"
    x-axis ["Ohne Beispiele", "Mit Beispielen"]
    y-axis "Genauigkeit (%)" 0 --> 100
    bar [97.5, 97.5]
```

Beide Promptvarianten erreichen dieselbe Genauigkeit von 97,5 %. Darüber hinaus stimmen die dokumentierten Modellantworten für alle 40 Testsätze vollständig überein.

Die zusätzlichen Beispiele führen in dieser Untersuchung somit weder zu einer Verbesserung noch zu einer Verschlechterung der Klassifikationsleistung.

Da das Modell bereits ohne Beispiele eine hohe Genauigkeit erreicht, besteht nur ein geringer Spielraum für eine weitere Verbesserung.

### 4.2 Vergleich der Wortverwendungskategorien

| Erwartete Kategorie | Ohne Beispiele | Mit Beispielen |
| --- | ---: | ---: |
| Wörtlich | 100 % | 100 % |
| Metaphorisch | 95 % | 95 % |

```mermaid
xychart-beta
    title "Genauigkeit nach Wortverwendung in beiden Haupttests"
    x-axis ["Wörtlich", "Metaphorisch"]
    y-axis "Genauigkeit (%)" 0 --> 100
    bar [100, 95]
```

Alle wörtlichen Wortverwendungen werden korrekt erkannt. Bei den metaphorischen Verwendungen wird jeweils ein Satz abweichend von der erwarteten Zuordnung klassifiziert.

Damit zeigt sich in beiden Promptvarianten eine geringfügig niedrigere Genauigkeit bei metaphorischen Wortverwendungen.

### 4.3 Fehleranalyse

In beiden deutschen Haupttests tritt derselbe Klassifikationsfehler auf.

| Kriterium | Angabe |
| --- | --- |
| Satznummer | 20 |
| Satz | Die Wanderin trägt die Verantwortung für die Gruppe. |
| Zielwort | trägt |
| Erwartete Zuordnung | metaphorisch |
| Modellantwort ohne Beispiele | wörtlich |
| Modellantwort mit Beispielen | wörtlich |

Die metaphorische Zuordnung beruht darauf, dass Verantwortung als tragbare Last dargestellt wird. Anders als beim körperlichen Tragen eines Gegenstandes wird die Bedeutung des Wortes auf einen abstrakten Bereich übertragen.

Eine mögliche Erklärung für die abweichende Modellantwort ist, dass „Verantwortung tragen“ eine geläufige und konventionalisierte übertragene Wortverwendung darstellt. Solche Ausdrücke werden im alltäglichen Sprachgebrauch möglicherweise weniger deutlich als bildlich wahrgenommen.

Da das Modell entsprechend der Aufgabenstellung keine Begründungen ausgeben sollte, lässt sich die tatsächliche Ursache der Klassifikation jedoch nicht feststellen.

Die erwartete Zuordnung wurde nach der Durchführung der Tests nicht verändert.

## 5. Auswertung der englischen Promptvarianten

Für die englische Stichprobe wurden die Testsätze 01–10 verwendet. Die Aufgabenanweisungen wurden ins Englische übersetzt, während die Testsätze, Zielwörter, Beispielsätze und Antwortkategorien deutsch blieben.

Für einen direkten Sprachvergleich werden ausschließlich die Ergebnisse derselben zehn Testsätze berücksichtigt.

| Promptvariante | Wörtlich korrekt | Metaphorisch korrekt | Insgesamt korrekt | Genauigkeit |
| --- | ---: | ---: | ---: | ---: |
| A – Deutsch, ohne Beispiele | 5/5 | 5/5 | 10/10 | 100 % |
| B – Deutsch, mit Beispielen | 5/5 | 5/5 | 10/10 | 100 % |
| A-EN – Englisch, ohne Beispiele | 5/5 | 5/5 | 10/10 | 100 % |
| B-EN – Englisch, mit Beispielen | 5/5 | 5/5 | 10/10 | 100 % |

```mermaid
xychart-beta
    title "Einfluss der Promptsprache auf die gemeinsame Stichprobe"
    x-axis ["A", "B", "A-EN", "B-EN"]
    y-axis "Genauigkeit (%)" 0 --> 100
    bar [100, 100, 100, 100]
```

Alle zehn Testsätze werden mit deutschen und englischen Aufgabenanweisungen korrekt klassifiziert.

Bei dieser Stichprobe ist somit kein Unterschied in der Klassifikationsleistung zwischen beiden Promptsprachen festzustellen.

Die Ergebnisse erlauben jedoch keine allgemeine Aussage darüber, welche Promptsprache besser geeignet ist. Untersucht wurden lediglich zehn ausgewählte Sätze, die das Modell zuvor bereits in den deutschen Haupttests bearbeitet hatte.

## 6. Vergleich mit ChatGPT

Ergänzend wurde ChatGPT als nicht offenes Vergleichsmodell untersucht. Die angezeigte Modellbezeichnung zum Zeitpunkt der Durchführung war GPT-6 Astra Mittel.

Für den Vergleich werden dieselben zehn Testsätze berücksichtigt.

| Modell | Ohne Beispiele | Mit Beispielen |
| --- | ---: | ---: |
| Mistral Small 4 | 10/10 (100 %) | 10/10 (100 %) |
| ChatGPT | 10/10 (100 %) | 10/10 (100 %) |

Beide Modelle unterscheiden bei den zehn gemeinsam untersuchten Testsätzen vollständig korrekt zwischen wörtlichen und metaphorischen Wortverwendungen.

Durch die Vorgabe gelöster Beispiele verändert sich die Genauigkeit bei keinem der beiden Modelle.

Ein Leistungsunterschied zwischen Mistral Small 4 und ChatGPT lässt sich für diese Stichprobe nicht feststellen.

Der Vergleich ist jedoch eingeschränkt, da sich unter anderem der Umfang der ursprünglichen Sammelprompts, die Reihenfolge der Testsätze und einzelne Formulierungen der Aufgabenstellungen unterscheiden. Außerdem sind die internen Modelleinstellungen und Systemanweisungen beider Plattformen nicht vollständig bekannt.

Daher kann aus den Ergebnissen nicht abgeleitet werden, dass beide Modelle grundsätzlich gleich leistungsfähig bei der Metaphernerkennung sind.

## 7. Vergleich mit den anfänglichen Erwartungen

Die in der Dokumentation zur [Prompt-Erprobung](../chats/prompt-erprobung.md) festgehaltenen Erwartungen werden mit den tatsächlichen Ergebnissen verglichen.

| Erwartung | Beobachtetes Ergebnis | Bewertung |
| --- | --- | --- |
| Mistral Small 4 ordnet einen großen Teil der Testsätze korrekt ein. | Beide deutschen Haupttests erreichen 97,5 %. | Bestätigt |
| Metaphorische Wortverwendungen bereiten größere Schwierigkeiten als wörtliche. | Wörtliche Fälle: 100 %; metaphorische Fälle: 95 %. | Teilweise bestätigt |
| Ungewöhnliche oder poetische Metaphern könnten besonders schwierig sein. | Der einzige Fehler betrifft eine geläufige übertragene Wortverwendung. | Nicht bestätigt |
| Gelöste Beispiele könnten die Klassifikationsleistung verbessern. | Beide Promptvarianten liefern identische Modellantworten. | Keine Verbesserung beobachtet |

Die hohe Gesamtgenauigkeit entspricht der Erwartung einer guten Klassifikationsleistung.

Überraschend ist, dass der einzige Fehler nicht bei einer ungewöhnlichen oder poetischen Metapher auftritt, sondern bei der alltäglichen Formulierung „Verantwortung tragen“.

Auch die erwartete mögliche Verbesserung durch gelöste Beispiele lässt sich anhand der Ergebnisse nicht feststellen.

## 8. Erkennbare Muster und Optimierungsmöglichkeiten

Aus den durchgeführten Tests ergeben sich folgende Beobachtungen:

- Wörtliche Wortverwendungen werden in allen untersuchten Varianten zuverlässig erkannt.
- Auch die meisten metaphorischen Wortverwendungen werden entsprechend der erwarteten Zuordnung korrekt klassifiziert.
- Der einzige Klassifikationsfehler betrifft eine geläufige übertragene Bedeutung.
- Die beiden gelösten Beispiele führen zu keiner beobachtbaren Veränderung der Modellantworten.
- Bei den zehn zusätzlich untersuchten Sätzen zeigt sich kein Unterschied zwischen deutschen und englischen Aufgabenanweisungen.
- Mistral Small 4 und ChatGPT erreichen bei den gemeinsamen zehn Testsätzen dieselbe Genauigkeit.

Für weiterführende Untersuchungen wäre insbesondere eine stärkere Berücksichtigung konventionalisierter Metaphern sinnvoll. Dadurch könnte geprüft werden, ob die beobachtete Schwierigkeit bei „Verantwortung tragen“ auch bei anderen geläufigen übertragenen Ausdrücken auftritt.

Weitere Möglichkeiten wären eine differenziertere Definition metaphorischer Wortverwendungen, ein größerer Datensatz und wiederholte Testdurchläufe in voneinander unabhängigen Chat-Sitzungen.

Diese Optimierungsmöglichkeiten wurden im vorliegenden Experiment nicht zusätzlich getestet.

## 9. Methodische Einschränkungen

### Umfang und Zusammensetzung des Datensatzes

Der Datensatz umfasst lediglich 40 gezielt zusammengestellte Sätze. Er stellt keine repräsentative Stichprobe metaphorischer Sprache dar.

Die erwarteten Zuordnungen wurden nicht unabhängig durch mehrere Personen überprüft. Insbesondere bei konventionalisierten Metaphern kann die Einordnung von der verwendeten Definition abhängen.

### Einfluss des Chatverlaufs

Die Mistral-Tests wurden innerhalb derselben Chat-Sitzung durchgeführt. Trotz der ausdrücklichen Anweisung, frühere Nachrichten nicht zu berücksichtigen, kann deren Einfluss nicht ausgeschlossen werden.

Die Promptvarianten ohne Beispiele enthalten zwar keine gelösten Beispiele in der jeweiligen Eingabe, stellen jedoch aufgrund des vorangegangenen Chatverlaufs keine vollständig isolierten Zero-Shot-Tests dar.

### Dokumentation der Modellantworten

Bei der Variante A wurde die Antwort zu Satz 30 separat in die Dokumentation aufgenommen. Es konnte nicht eindeutig festgestellt werden, ob diese bereits in der ursprünglichen Modellausgabe enthalten war oder erst nachträglich ausgegeben wurde.

Die berechnete Trefferquote berücksichtigt die vollständig dokumentierten 40 Antworten.

### Anzahl der Testdurchläufe

Für jede Haupttestvariante wurde ein Sammeltest durchgeführt. Dadurch lassen sich keine Aussagen über die Stabilität der Ergebnisse bei wiederholter Durchführung treffen.

### Vergleichbarkeit der Modelle und Promptsprachen

Die englischen Promptvarianten und der ergänzende ChatGPT-Vergleich umfassen lediglich zehn Testsätze.

Unterschiedliche Testbedingungen und nicht vollständig bekannte interne Modellkonfigurationen schränken die Vergleichbarkeit zusätzlich ein.

### Umfang der untersuchten Funktionalität

Das Modell musste jeweils ein vorgegebenes Zielwort im Satzkontext klassifizieren. Die selbstständige Identifikation von Metaphern innerhalb längerer Texte wurde nicht untersucht.

## 10. Fazit und Beantwortung der Forschungsfrage

Mistral Small 4 erreicht bei den beiden deutschen Haupttests eine Genauigkeit von jeweils 97,5 %. Das Modell kann somit bei der vorliegenden Auswahl wörtliche und metaphorische Wortverwendungen überwiegend zuverlässig unterscheiden.

Die zusätzlichen Lösungsbeispiele im Prompt führen zu keiner beobachtbaren Verbesserung der Klassifikationsleistung.

Auch bei der englischen Stichprobe und dem Vergleich mit ChatGPT lassen sich anhand der gemeinsamen zehn Testsätze keine Leistungsunterschiede feststellen.

Der wiederholt auftretende Fehler bei „Verantwortung tragen“ verdeutlicht, dass auch ein Sprachmodell mit hoher Gesamtgenauigkeit Schwierigkeiten bei einzelnen geläufigen übertragenen Wortverwendungen haben kann.

Insgesamt zeigen die Ergebnisse, dass Mistral Small 4 für die untersuchte Klassifikationsaufgabe unter den gewählten Bedingungen gut geeignet ist.

Aufgrund der begrenzten Datengrundlage, der gemeinsamen Chat-Sitzung und der fehlenden Wiederholungsdurchläufe lassen sich die Ergebnisse jedoch nicht auf die Metaphernerkennung im Allgemeinen übertragen.

## 11. Datengrundlage und Testprotokolle

- [Datensatz](../daten/testsaetze.md)
- [Modell und Promptstruktur](../prompts/modell-und-promptstruktur.md)
- [Deutscher Prompt ohne Beispiele](../prompts/prompt-ohne-beispiele.md)
- [Deutscher Prompt mit Beispielen](../prompts/prompt-mit-beispielen.md)
- [Englische Promptvarianten](../prompts/prompts-englisch.md)
- [Deutsche Haupttests](../chats/haupttests-deutsch.md)
- [Englische Haupttests](../chats/haupttests-englisch.md)
- [Ergänzender Vergleich mit ChatGPT](../chats/vergleich-chatgpt.md)
- [Python-Skript zur Ergebnisauswertung](../code/auswerten.py)
