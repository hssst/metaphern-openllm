# Deutsche Haupttests mit Mistral Small 4

## Testbedingungen

- Modell: Mistral Small 4 (Mistral-Small-4-119B-2603)
- Plattform: KI-connect
- Reasoning-Einstellung: Hoch
- Sprache der Aufgabenstellung: Deutsch
- Anzahl der Testsätze pro Variante: 40
- Antwortkategorien: wörtlich, metaphorisch
- Durchführung: innerhalb derselben Chat-Sitzung

Beide Promptvarianten verwenden dieselben Testsätze in derselben Reihenfolge. Der Unterschied besteht in der zusätzlichen Vorgabe von zwei gelösten Beispielen bei Variante B.

## Test A – Ohne Beispiele

### Verwendeter Prompt

Der vollständige Prompt einschließlich aller Testsätze befindet sich in [prompt-ohne-beispiele.md](../prompts/prompt-ohne-beispiele.md).

### Dokumentierte Modellantworten

```text
23 wörtlich
08 metaphorisch
36 metaphorisch
11 wörtlich
02 metaphorisch
19 wörtlich
31 wörtlich
14 metaphorisch
27 wörtlich
40 metaphorisch
06 metaphorisch
17 wörtlich
25 wörtlich
34 metaphorisch
03 wörtlich
22 metaphorisch
10 metaphorisch
37 wörtlich
16 metaphorisch
29 wörtlich
01 wörtlich
32 metaphorisch
24 metaphorisch
09 wörtlich
38 metaphorisch
15 wörtlich
05 wörtlich
28 metaphorisch
33 wörtlich
12 metaphorisch
20 wörtlich
07 wörtlich
35 wörtlich
04 metaphorisch
26 metaphorisch
21 wörtlich
18 metaphorisch
39 wörtlich
13 wörtlich
30 metaphorisch
```

Hinweis zur Dokumentation: Die Antwort zu Satz 30 wurde separat ergänzt. Es lässt sich anhand der vorliegenden Dokumentation nicht eindeutig feststellen, ob diese Antwort bereits in der ursprünglichen Modellausgabe enthalten war oder erst nachträglich ausgegeben wurde.

### Ergebnis

- Richtige Zuordnungen: 39 von 40
- Falsche Zuordnungen: 1 von 40
- Genauigkeit: 97,5 %

## Test B – Mit Beispielen

### Verwendeter Prompt

Der vollständige Prompt einschließlich der beiden gelösten Beispiele und aller Testsätze befindet sich in [prompt-mit-beispielen.md](../prompts/prompt-mit-beispielen.md).

### Dokumentierte Modellantworten

```text
23 wörtlich
08 metaphorisch
36 metaphorisch
11 wörtlich
02 metaphorisch
19 wörtlich
31 wörtlich
14 metaphorisch
27 wörtlich
40 metaphorisch
06 metaphorisch
17 wörtlich
25 wörtlich
34 metaphorisch
03 wörtlich
22 metaphorisch
10 metaphorisch
37 wörtlich
16 metaphorisch
29 wörtlich
01 wörtlich
32 metaphorisch
24 metaphorisch
09 wörtlich
38 metaphorisch
15 wörtlich
05 wörtlich
28 metaphorisch
33 wörtlich
12 metaphorisch
20 wörtlich
07 wörtlich
35 wörtlich
04 metaphorisch
26 metaphorisch
21 wörtlich
18 metaphorisch
39 wörtlich
13 wörtlich
30 metaphorisch
```

### Ergebnis

- Richtige Zuordnungen: 39 von 40
- Falsche Zuordnungen: 1 von 40
- Genauigkeit: 97,5 %

## Vergleich der beiden Haupttests

| Kriterium | Variante A | Variante B |
| --- | --- | --- |
| Anzahl der Testsätze | 40 | 40 |
| Richtige Zuordnungen | 39 | 39 |
| Falsche Zuordnungen | 1 | 1 |
| Wörtliche Verwendungen korrekt | 20/20 | 20/20 |
| Metaphorische Verwendungen korrekt | 19/20 | 19/20 |
| Genauigkeit | 97,5 % | 97,5 % |

## Fehlerhafte Zuordnung

In beiden Haupttests wurde derselbe Satz abweichend von der erwarteten Zuordnung klassifiziert.

| Kriterium | Angabe |
| --- | --- |
| Satznummer | 20 |
| Satz | Die Wanderin trägt die Verantwortung für die Gruppe. |
| Untersuchte Wortverwendung | trägt |
| Erwartete Zuordnung | metaphorisch |
| Modellantwort A | wörtlich |
| Modellantwort B | wörtlich |

Die erwartete Zuordnung basiert darauf, dass Verantwortung als tragbare Last dargestellt wird.

Da das Modell keine Begründungen ausgeben sollte, lässt sich die genaue Ursache der abweichenden Klassifikation nicht feststellen. Eine mögliche Erklärung ist, dass es sich um eine geläufige übertragene Wortverwendung handelt.

## Zusammenfassung

Beide Promptvarianten erreichen dieselbe Genauigkeit und liefern für alle Testsätze dieselben dokumentierten Klassifikationen. Durch die zusätzlichen Lösungsbeispiele konnte in dieser Untersuchung keine Verbesserung der Genauigkeit festgestellt werden.

Da beide Tests innerhalb derselben Chat-Sitzung durchgeführt wurden, kann ein Einfluss vorheriger Nachrichten auf die Ergebnisse nicht ausgeschlossen werden.

Die Ergebnisse beziehen sich ausschließlich auf die untersuchten Testsätze und die gewählten Testbedingungen.
