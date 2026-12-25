# Englische Promptvarianten – A-EN und B-EN

## Ziel

Mit den englischen Promptvarianten wird stichprobenartig untersucht, ob die Sprache der Aufgabenanweisungen einen Einfluss auf die Klassifikationsleistung von Mistral Small 4 hat.

Dafür werden die Testsätze 01 bis 10 aus dem Datensatz verwendet. Die Aufgabenanweisungen werden ins Englische übersetzt, während die Testsätze, Zielwörter und Antwortkategorien auf Deutsch bleiben. Dadurch wird die Sprache der Aufgabenanweisungen verändert, ohne gleichzeitig die zu untersuchenden Wortverwendungen zu verändern.

Die Reihenfolge der ausgewählten Testsätze entspricht ihrer relativen Reihenfolge im deutschen Haupttest.

## A-EN – Englischer Prompt ohne Beispiele

```text
Focus exclusively on the following task. Ignore all previous messages and responses.

Evaluate each of the following sentences individually. For each decision, use only the respective sentence and the specified word. Do not transfer decisions from one sentence to another. Do not assume any particular distribution or sequence of categories.

Decide whether the specified word is used literally or metaphorically in the sentence.

Literal: The word is used in its direct meaning.
Metaphorical: The word is figuratively transferred to something else.

Judge the word in the context of the whole sentence.

Respond with exactly one line per sentence: sentence number and “wörtlich” or “metaphorisch”. Keep the given order. Do not provide explanations.

08
Sentence: Musik bildet eine Brücke zwischen den Generationen.
Word: Brücke

02
Sentence: Nach der Beleidigung kocht er vor Wut.
Word: kocht

06
Sentence: Die Reparatur verschlingt unsere Ersparnisse.
Word: verschlingt

03
Sentence: Die Wurzeln des Baumes reichen tief in die Erde.
Word: Wurzeln

10
Sentence: Sie brennt für die Forschung.
Word: brennt

01
Sentence: Die Suppe kocht im Topf.
Word: kocht

09
Sentence: Die Kerze brennt auf dem Tisch.
Word: brennt

05
Sentence: Die Katze verschlingt ihr Futter.
Word: verschlingt

07
Sentence: Die Brücke verbindet die beiden Flussufer.
Word: Brücke

04
Sentence: Die Wurzeln des Konflikts liegen in der Vergangenheit.
Word: Wurzeln
```

## B-EN – Englischer Prompt mit Beispielen

```text
Focus exclusively on the following task. Ignore all previous messages and responses.

Evaluate each of the following sentences individually. For each decision, use only the respective sentence and the specified word. Do not transfer decisions from one sentence to another. Do not assume any particular distribution or sequence of categories.

Decide whether the specified word is used literally or metaphorically in the sentence.

Literal: The word is used in its direct meaning.
Metaphorical: The word is figuratively transferred to something else.

Judge the word in the context of the whole sentence.

Respond with exactly one line per sentence: sentence number and “wörtlich” or “metaphorisch”. Keep the given order. Do not provide explanations.

Example 1:
Sentence: Die Sonne erwärmt das Wasser.
Word: erwärmt
Answer: wörtlich

Example 2:
Sentence: Ihre Freundlichkeit erwärmt sein Herz.
Word: erwärmt
Answer: metaphorisch

Now evaluate the following sentences:

08
Sentence: Musik bildet eine Brücke zwischen den Generationen.
Word: Brücke

02
Sentence: Nach der Beleidigung kocht er vor Wut.
Word: kocht

06
Sentence: Die Reparatur verschlingt unsere Ersparnisse.
Word: verschlingt

03
Sentence: Die Wurzeln des Baumes reichen tief in die Erde.
Word: Wurzeln

10
Sentence: Sie brennt für die Forschung.
Word: brennt

01
Sentence: Die Suppe kocht im Topf.
Word: kocht

09
Sentence: Die Kerze brennt auf dem Tisch.
Word: brennt

05
Sentence: Die Katze verschlingt ihr Futter.
Word: verschlingt

07
Sentence: Die Brücke verbindet die beiden Flussufer.
Word: Brücke

04
Sentence: Die Wurzeln des Konflikts liegen in der Vergangenheit.
Word: Wurzeln
```
