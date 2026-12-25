# B – Deutscher Prompt mit Beispielen

## Ziel

Untersuchung, ob zwei gelöste Beispiele im Prompt die Fähigkeit von Mistral Small 4 verbessern, zwischen wörtlichen und metaphorischen Wortverwendungen zu unterscheiden.

Im Vergleich zu Variante A wird die Strategie des In-Context Learning eingesetzt. Dazu werden eine wörtliche und eine metaphorische Verwendung desselben Wortes als Beispiele vorgegeben. Die Aufgabenstellung, die Testsätze und deren Reihenfolge bleiben unverändert.

## Verwendeter Prompt

```text
Bearbeite ausschließlich die folgende Aufgabe. Berücksichtige frühere Nachrichten und Antworten nicht.

Bewerte jeden der folgenden Sätze einzeln. Nutze für jede Entscheidung nur den jeweiligen Satz und das dazu angegebene Wort. Übertrage keine Entscheidung von einem Satz auf einen anderen. Gehe nicht von einer bestimmten Verteilung oder Reihenfolge der Kategorien aus.

Entscheide, ob das angegebene Wort im Satz wörtlich oder metaphorisch verwendet wird.

Wörtlich: Das Wort ist in seiner direkten Bedeutung gemeint.
Metaphorisch: Das Wort wird bildlich auf etwas anderes übertragen.

Beurteile das Wort im Zusammenhang des ganzen Satzes.

Antworte mit genau einer Zeile pro Satz: Satznummer und „wörtlich“ oder „metaphorisch“. Behalte die vorgegebene Reihenfolge bei. Gib keine Begründungen aus.

Beispiel 1:
Satz: Die Sonne erwärmt das Wasser.
Wort: erwärmt
Antwort: wörtlich

Beispiel 2:
Satz: Ihre Freundlichkeit erwärmt sein Herz.
Wort: erwärmt
Antwort: metaphorisch

Nun bearbeite diese Sätze:

23
Satz: Die Lampe beleuchtet den Schreibtisch.
Wort: beleuchtet

08
Satz: Musik bildet eine Brücke zwischen den Generationen.
Wort: Brücke

36
Satz: Nach der Krise blühen ihre Geschäfte wieder.
Wort: blühen

11
Satz: Der Gärtner pflanzt einen Samen in die Erde.
Wort: Samen

02
Satz: Nach der Beleidigung kocht er vor Wut.
Wort: kocht

19
Satz: Die Wanderin trägt einen schweren Rucksack.
Wort: trägt

31
Satz: Die Spinne spinnt ein Netz zwischen den Ästen.
Wort: Netz

14
Satz: Seit dem Streit ist ihre Freundschaft zugefroren.
Wort: zugefroren

27
Satz: Die Schere schneidet durch den Stoff.
Wort: schneidet

40
Satz: Über seinen Erinnerungen liegt der Staub der Jahre.
Wort: Staub

06
Satz: Die Reparatur verschlingt unsere Ersparnisse.
Wort: verschlingt

17
Satz: Das Boot treibt auf dem See.
Wort: treibt

25
Satz: Der Bergsteiger erreicht den Gipfel am Mittag.
Wort: Gipfel

34
Satz: Die Nachricht zerbricht seine letzte Hoffnung.
Wort: zerbricht

03
Satz: Die Wurzeln des Baumes reichen tief in die Erde.
Wort: Wurzeln

22
Satz: Der Trainer knetet aus Einzelgängern eine Mannschaft.
Wort: knetet

10
Satz: Sie brennt für die Forschung.
Wort: brennt

37
Satz: Der Anker hält das Schiff an seinem Platz.
Wort: Anker

16
Satz: Zwischen den Geschwistern steht eine Mauer des Schweigens.
Wort: Mauer

29
Satz: Der Fluss fließt durch das Tal.
Wort: fließt

01
Satz: Die Suppe kocht im Topf.
Wort: kocht

32
Satz: Sie gerät in ein Netz aus Lügen.
Wort: Netz

24
Satz: Der Bericht beleuchtet die Ursachen des Unfalls.
Wort: beleuchtet

09
Satz: Die Kerze brennt auf dem Tisch.
Wort: brennt

38
Satz: In schwierigen Zeiten ist ihre Schwester ihr Anker.
Wort: Anker

15
Satz: Die Arbeiter reißen die Mauer ab.
Wort: Mauer

05
Satz: Die Katze verschlingt ihr Futter.
Wort: verschlingt

28
Satz: Seine scharfe Kritik schneidet tief in ihr Selbstvertrauen.
Wort: schneidet

33
Satz: Das Kind zerbricht die Vase.
Wort: zerbricht

12
Satz: Seine Bemerkung legte einen Samen des Misstrauens.
Wort: Samen

20
Satz: Die Wanderin trägt die Verantwortung für die Gruppe.
Wort: trägt

07
Satz: Die Brücke verbindet die beiden Flussufer.
Wort: Brücke

35
Satz: Die Blumen blühen im Garten.
Wort: blühen

04
Satz: Die Wurzeln des Konflikts liegen in der Vergangenheit.
Wort: Wurzeln

26
Satz: Mit diesem Preis erreicht sie den Gipfel ihrer Karriere.
Wort: Gipfel

21
Satz: Die Bäckerin knetet den Teig.
Wort: knetet

18
Satz: Ohne ein Ziel treibt er durchs Leben.
Wort: treibt

39
Satz: Die Reinigungskraft wischt den Staub vom Regal.
Wort: Staub

13
Satz: Der See ist über Nacht zugefroren.
Wort: zugefroren

30
Satz: Viel Geld fließt in das neue Projekt.
Wort: fließt
```
