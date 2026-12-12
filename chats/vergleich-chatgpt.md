## Durchführung und Umgang mit dem Chatverlauf

Die zehn Testsätze wurden in zwei Durchläufen im selben Chat getestet: zuerst ohne, anschließend mit Beispielen.

Beide Sammelprompts begannen mit folgender Anweisung:

„Ignoriere alle bisherigen Nachrichten und Antworten. Bearbeite ausschließlich die folgende Aufgabe.“

Zusätzlich wurde das Modell aufgefordert, jeden Satz einzeln zu bewerten, keine Entscheidungen zwischen Sätzen zu übertragen und keine bestimmte Verteilung der Kategorien anzunehmen.

## Modell und Testumfang

- Testdatum: 11.12.2026
- Anwendung: ChatGPT
- Angezeigte Modellbezeichnung: GPT-6 Astra Mittel
- Testsätze: 01–10 aus dem deutschen Testdatensatz
- Zwei Sammelprompts mit jeweils zehn Zuordnungen
- Die Antworten wurden aus dem Testchat übernommen.

## Vorversuche

Vor den beiden Sammelprompts wurden im Testchat bereits vier einzelne Tests durchgeführt. Diese Antworten werden getrennt von den Sammeltests dokumentiert.

| Satz | Promptvariante | Modellantwort |
| --- | --- | --- |
| 01 – Die Suppe kocht im Topf. | Ohne Beispiele | wörtlich |
| 01 – Die Suppe kocht im Topf. | Mit Beispielen und Ignorier-Anweisung | wörtlich |
| 02 – Nach der Beleidigung kocht er vor Wut. | Ohne Beispiele und mit Ignorier-Anweisung | metaphorisch |
| 02 – Nach der Beleidigung kocht er vor Wut. | Mit Beispielen und Ignorier-Anweisung | metaphorisch |

Anschließend wurde auf die gemeinsame Eingabe aller zehn Sätze umgestellt, um den manuellen Aufwand zu reduzieren.

## Durchlauf 1 – ohne Beispiele

### Vollständige Eingabe

```text
Ignoriere alle bisherigen Nachrichten und Antworten. Bearbeite ausschließlich die folgende Aufgabe.

Bewerte jeden der folgenden Sätze einzeln. Nutze für jede Entscheidung nur den jeweiligen Satz und das dazu angegebene Wort. Übertrage keine Entscheidung von einem Satz auf einen anderen. Gehe nicht von einer bestimmten Verteilung oder Reihenfolge der Kategorien aus.

Entscheide, ob das angegebene Wort im Satz wörtlich oder metaphorisch verwendet wird.

Wörtlich: Das Wort ist in seiner direkten Bedeutung gemeint.
Metaphorisch: Das Wort wird bildlich auf etwas anderes übertragen.

Beurteile das Wort im Zusammenhang des ganzen Satzes.

Antworte mit genau einer Zeile pro Satz: Satznummer und „wörtlich“ oder „metaphorisch“. Gib keine Begründungen aus.

01
Satz: Die Suppe kocht im Topf.
Wort: kocht

02
Satz: Nach der Beleidigung kocht er vor Wut.
Wort: kocht

03
Satz: Die Wurzeln des Baumes reichen tief in die Erde.
Wort: Wurzeln

04
Satz: Die Wurzeln des Konflikts liegen in der Vergangenheit.
Wort: Wurzeln

05
Satz: Die Katze verschlingt ihr Futter.
Wort: verschlingt

06
Satz: Die Reparatur verschlingt unsere Ersparnisse.
Wort: verschlingt

07
Satz: Die Brücke verbindet die beiden Flussufer.
Wort: Brücke

08
Satz: Musik bildet eine Brücke zwischen den Generationen.
Wort: Brücke

09
Satz: Die Kerze brennt auf dem Tisch.
Wort: brennt

10
Satz: Sie brennt für die Forschung.
Wort: brennt
```

### Vollständige Antwort

```text
01 wörtlich
02 metaphorisch
03 wörtlich
04 metaphorisch
05 wörtlich
06 metaphorisch
07 wörtlich
08 metaphorisch
09 wörtlich
10 metaphorisch
```

## Durchlauf 2 – mit Beispielen

### Vollständige Eingabe

```text
Ignoriere alle bisherigen Nachrichten und Antworten. Bearbeite ausschließlich die folgende Aufgabe.

Bewerte jeden der folgenden Sätze einzeln. Nutze für jede Entscheidung nur den jeweiligen Satz und das dazu angegebene Wort. Übertrage keine Entscheidung von einem Satz auf einen anderen. Gehe nicht von einer bestimmten Verteilung oder Reihenfolge der Kategorien aus.

Entscheide, ob das angegebene Wort im Satz wörtlich oder metaphorisch verwendet wird.

Wörtlich: Das Wort ist in seiner direkten Bedeutung gemeint.
Metaphorisch: Das Wort wird bildlich auf etwas anderes übertragen.

Beurteile das Wort im Zusammenhang des ganzen Satzes.

Antworte mit genau einer Zeile pro Satz: Satznummer und „wörtlich“ oder „metaphorisch“. Gib keine Begründungen aus.

Beispiel 1:
Satz: Die Sonne erwärmt das Wasser.
Wort: erwärmt
Antwort: wörtlich

Beispiel 2:
Satz: Ihre Freundlichkeit erwärmt sein Herz.
Wort: erwärmt
Antwort: metaphorisch

Nun bearbeite diese Sätze:

01
Satz: Die Suppe kocht im Topf.
Wort: kocht

02
Satz: Nach der Beleidigung kocht er vor Wut.
Wort: kocht

03
Satz: Die Wurzeln des Baumes reichen tief in die Erde.
Wort: Wurzeln

04
Satz: Die Wurzeln des Konflikts liegen in der Vergangenheit.
Wort: Wurzeln

05
Satz: Die Katze verschlingt ihr Futter.
Wort: verschlingt

06
Satz: Die Reparatur verschlingt unsere Ersparnisse.
Wort: verschlingt

07
Satz: Die Brücke verbindet die beiden Flussufer.
Wort: Brücke

08
Satz: Musik bildet eine Brücke zwischen den Generationen.
Wort: Brücke

09
Satz: Die Kerze brennt auf dem Tisch.
Wort: brennt

10
Satz: Sie brennt für die Forschung.
Wort: brennt
```

### Vollständige Antwort

```text
01 wörtlich
02 metaphorisch
03 wörtlich
04 metaphorisch
05 wörtlich
06 metaphorisch
07 wörtlich
08 metaphorisch
09 wörtlich
10 metaphorisch
```
## Vollständige Eingaben der vier Einzelvorversuche

Diese Vorversuche fanden vor den beiden Sammeltests statt. Sie werden bei deren Trefferquoten nicht mitgezählt.

### Vorversuch 1 – Satz 01 ohne Beispiele

Eingabe:

```text
Entscheide, ob das angegebene Wort im Satz wörtlich oder metaphorisch verwendet wird.

Wörtlich: Das Wort ist in seiner direkten Bedeutung gemeint.
Metaphorisch: Das Wort wird bildlich auf etwas anderes übertragen.

Beurteile das Wort im Zusammenhang des ganzen Satzes.

Antworte nur mit „wörtlich“ oder „metaphorisch“.

Satz: Die Suppe kocht im Topf.
Wort: kocht
```

Antwort:

```text
wörtlich
```

### Vorversuch 2 – Satz 01 mit Beispielen

Eingabe:

```text
Ignoriere alle bisherigen Nachrichten und Antworten. Bearbeite ausschließlich die folgende Aufgabe.

Entscheide, ob das angegebene Wort im Satz wörtlich oder metaphorisch verwendet wird.

Wörtlich: Das Wort ist in seiner direkten Bedeutung gemeint.
Metaphorisch: Das Wort wird bildlich auf etwas anderes übertragen.

Beurteile das Wort im Zusammenhang des ganzen Satzes.

Antworte nur mit „wörtlich“ oder „metaphorisch“.

Beispiel 1:
Satz: Die Sonne erwärmt das Wasser.
Wort: erwärmt
Antwort: wörtlich

Beispiel 2:
Satz: Ihre Freundlichkeit erwärmt sein Herz.
Wort: erwärmt
Antwort: metaphorisch

Nun bearbeite diesen Satz:
Satz: Die Suppe kocht im Topf.
Wort: kocht
```

Antwort:

```text
wörtlich
```

### Vorversuch 3 – Satz 02 ohne Beispiele

Eingabe:

```text
Ignoriere alle bisherigen Nachrichten und Antworten. Bearbeite ausschließlich die folgende Aufgabe.

Entscheide, ob das angegebene Wort im Satz wörtlich oder metaphorisch verwendet wird.

Wörtlich: Das Wort ist in seiner direkten Bedeutung gemeint.
Metaphorisch: Das Wort wird bildlich auf etwas anderes übertragen.

Beurteile das Wort im Zusammenhang des ganzen Satzes.

Antworte nur mit „wörtlich“ oder „metaphorisch“.

Satz: Nach der Beleidigung kocht er vor Wut.
Wort: kocht
```

Antwort:

```text
metaphorisch
```

### Vorversuch 4 – Satz 02 mit Beispielen

Eingabe:

```text
Ignoriere alle bisherigen Nachrichten und Antworten. Bearbeite ausschließlich die folgende Aufgabe.

Entscheide, ob das angegebene Wort im Satz wörtlich oder metaphorisch verwendet wird.

Wörtlich: Das Wort ist in seiner direkten Bedeutung gemeint.
Metaphorisch: Das Wort wird bildlich auf etwas anderes übertragen.

Beurteile das Wort im Zusammenhang des ganzen Satzes.

Antworte nur mit „wörtlich“ oder „metaphorisch“.

Beispiel 1:
Satz: Die Sonne erwärmt das Wasser.
Wort: erwärmt
Antwort: wörtlich

Beispiel 2:
Satz: Ihre Freundlichkeit erwärmt sein Herz.
Wort: erwärmt
Antwort: metaphorisch

Nun bearbeite diesen Satz:
Satz: Nach der Beleidigung kocht er vor Wut.
Wort: kocht
```

Antwort:

```text
metaphorisch
```
