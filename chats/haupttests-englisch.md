# Englische Haupttests mit Mistral Small 4

## Ziel

Ergänzend zu den deutschen Haupttests wurde untersucht, ob eine englischsprachige Aufgabenstellung die Klassifikationsleistung des Modells beeinflusst.

## Testbedingungen

- Modell: Mistral Small 4 (Mistral-Small-4-119B-2603)
- Plattform: KI-connect
- Reasoning-Einstellung: Hoch
- Sprache der Aufgabenstellung: Englisch
- Sprache der Testsätze: Deutsch
- Anzahl der Testsätze pro Variante: 10
- Antwortkategorien: wörtlich, metaphorisch
- Durchführung: innerhalb derselben Chat-Sitzung

Für beide englischen Promptvarianten wurden die Testsätze 01–10 des Hauptdatensatzes in derselben gemischten Reihenfolge verwendet. Die Auswahl enthält fünf wörtliche und fünf metaphorische Wortverwendungen.

Die Reihenfolge entspricht der relativen Reihenfolge dieser zehn Testsätze in den deutschen Haupttests.

Die Aufgabenstellung wurde ins Englische übersetzt. Die Testsätze, Antwortkategorien und gelösten Beispiele blieben deutsch.

## Test A-EN – Ohne Beispiele

### Verwendeter Prompt

Der vollständige Prompt befindet sich in [prompts-englisch.md](../prompts/prompts-englisch.md).

### Dokumentierte Modellantworten

```text
08 metaphorisch
02 metaphorisch
06 metaphorisch
03 wörtlich
10 metaphorisch
01 wörtlich
09 wörtlich
05 wörtlich
07 wörtlich
04 metaphorisch
```

### Ergebnis

- Richtige Zuordnungen: 10 von 10
- Falsche Zuordnungen: 0 von 10
- Genauigkeit: 100 %

## Test B-EN – Mit Beispielen

### Verwendeter Prompt

Der vollständige Prompt einschließlich der beiden gelösten Beispiele befindet sich in [prompts-englisch.md](../prompts/prompts-englisch.md).

### Dokumentierte Modellantworten

```text
08 metaphorisch
02 metaphorisch
06 metaphorisch
03 wörtlich
10 metaphorisch
01 wörtlich
09 wörtlich
05 wörtlich
07 wörtlich
04 metaphorisch
```

### Ergebnis

- Richtige Zuordnungen: 10 von 10
- Falsche Zuordnungen: 0 von 10
- Genauigkeit: 100 %

## Vergleich der englischen Promptvarianten

| Kriterium | Variante A-EN | Variante B-EN |
| --- | --- | --- |
| Anzahl der Testsätze | 10 | 10 |
| Richtige Zuordnungen | 10 | 10 |
| Falsche Zuordnungen | 0 | 0 |
| Wörtliche Verwendungen korrekt | 5/5 | 5/5 |
| Metaphorische Verwendungen korrekt | 5/5 | 5/5 |
| Genauigkeit | 100 % | 100 % |

## Vergleich mit den deutschen Haupttests

Für einen direkten Vergleich der Promptsprachen werden ausschließlich die zehn Testsätze berücksichtigt, die sowohl in den deutschen als auch in den englischen Tests enthalten sind.

| Promptvariante | Richtige Zuordnungen | Genauigkeit |
| --- | --- | --- |
| A – Deutsch, ohne Beispiele | 10/10 | 100 % |
| B – Deutsch, mit Beispielen | 10/10 | 100 % |
| A-EN – Englisch, ohne Beispiele | 10/10 | 100 % |
| B-EN – Englisch, mit Beispielen | 10/10 | 100 % |

Bei dieser Teilmenge konnte weder durch die englischsprachige Aufgabenstellung noch durch die zusätzlichen Lösungsbeispiele eine Veränderung der Klassifikationsleistung festgestellt werden.

## Methodische Einschränkungen

Die englischen Tests umfassen lediglich zehn Testsätze. Ein Vergleich der Genauigkeit mit dem vollständigen deutschen Datensatz aus 40 Sätzen ist daher nur eingeschränkt aussagekräftig.

Die englischen Tests wurden innerhalb derselben Chat-Sitzung wie die deutschen Haupttests durchgeführt. Da dem Modell die untersuchten Sätze bereits zuvor vorgelegt wurden, kann ein Einfluss früherer Nachrichten nicht ausgeschlossen werden.

Obwohl die relative Reihenfolge der zehn Testsätze beibehalten wurde, unterscheiden sich die deutschen und englischen Haupttests hinsichtlich des Umfangs der jeweiligen Sammelprompts.

## Zusammenfassung

Beide englischen Promptvarianten erreichen bei der untersuchten Teilmenge eine Genauigkeit von 100 %. Alle zehn Testsätze wurden unabhängig von der Sprache der Aufgabenstellung und der Vorgabe gelöster Beispiele korrekt klassifiziert.

Aufgrund der kleinen Stichprobe und der gemeinsamen Chat-Sitzung lassen sich daraus keine allgemeinen Aussagen über den Einfluss der Promptsprache ableiten.

Die weiterführende Interpretation der Ergebnisse befindet sich in der [Ergebnisauswertung](../auswertung/README.md).
