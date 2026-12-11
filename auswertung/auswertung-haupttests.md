# Auswertung der deutschen Haupttests

Testdatum: 09.12.2026  
Modell: `qwen2.5vl:3b` über Ollama, Quantisierung Q4_K_M  
Quelle: `chats/lauf-20261209-151931-980.zip` (zur Ansicht der einzelnen JSON-Dateien herunterladen und entpacken)

## Durchführung und Prüfung

40 deutsche Testsätze wurden mit zwei Promptvarianten getestet, insgesamt 80 Antworten. Je 20 Sätze sind laut den vorab gespeicherten Zuordnungen wörtlich bzw. metaphorisch. A2 enthält Definitionen ohne Beispiele; B2 ergänzt zwei gelöste Beispiele. Jeder Aufruf enthält nur den aktuellen Prompt und Testsatz, keinen vorherigen Chatverlauf. Die Temperatur beträgt bei allen Aufrufen 0,0001.

Alle 80 Eingaben und Antworten sind vorhanden. Die Eingaben stimmen mit den gespeicherten Promptvorlagen und Testsätzen überein. Alle Antworten sind als abgeschlossen gespeichert und enthalten genau „wörtlich“ oder „metaphorisch“. Es gibt keine fehlenden oder uneindeutigen Antworten. Bewertet wurde die Übereinstimmung mit den erwarteten Zuordnungen in `laufdaten.json`; die Zuordnungen wurden für diese Auswertung nicht verändert.

## Ergebnisse

| Variante | Insgesamt richtig | Wörtliche Fälle richtig | Metaphorische Fälle richtig |
| --- | --- | --- | --- |
| A2 – ohne Beispiele | 26/40 (65 %) | 20/20 (100 %) | 6/20 (30 %) |
| B2 – mit Beispielen | 20/40 (50 %) | 20/20 (100 %) | 0/20 (0 %) |

Der Anteil richtiger Antworten wird als Anzahl richtiger Antworten geteilt durch Anzahl geprüfter Fälle berechnet. Die Prozentwerte je Kategorie beziehen sich jeweils auf 20 Fälle.

## Beobachtungen und Fehler

A2 antwortet 34-mal „wörtlich“ und 6-mal „metaphorisch“. B2 antwortet bei allen 40 Sätzen „wörtlich“. Alle Fehler betreffen metaphorische Verwendungen, die als wörtlich eingeordnet werden. A2 macht 14 Fehler, B2 macht 20 Fehler.

A2 erkennt die metaphorischen Verwendungen in den Sätzen 08, 12, 18, 32, 34 und 40. B2 erkennt keine davon. Beispielsweise wird „Brücke“ in „Musik bildet eine Brücke zwischen den Generationen.“ von A2 richtig als metaphorisch erkannt, von B2 jedoch als wörtlich eingeordnet.

Beide Varianten verfehlen zum Beispiel „Wurzeln“ in „Die Wurzeln des Konflikts liegen in der Vergangenheit.“: Gemeint sind die Ursachen des Konflikts und keine Pflanzenteile. Ebenso wird „brennt“ in „Sie brennt für die Forschung.“ von beiden Varianten als wörtlich eingeordnet, obwohl damit Begeisterung gemeint ist.

Die zusätzlichen Beispiele verbessern die Ergebnisse in diesem Durchlauf nicht: B2 liegt 15 Prozentpunkte unter A2. B2 erreicht genau das Ergebnis einer einfachen Regel, die immer „wörtlich“ ausgibt. Die 100 % bei wörtlichen Fällen belegen deshalb für sich allein keine zuverlässige Unterscheidung beider Kategorien.

## Einordnung und Grenzen

Die Forschungsfrage lässt sich für diesen Test so beantworten: Das Modell erkennt mit diesen Prompts wörtliche Fälle durchgehend, übersieht jedoch die meisten oder alle metaphorischen Fälle. Die verwendeten Beispiele führen hier zu schlechteren Ergebnissen. Daraus folgt nicht, dass Beispiele in Prompts allgemein schaden; untersucht wurden nur diese zwei Beispiele und diese beiden Varianten bei einem Modell.

Die Auswertung umfasst einen Durchlauf mit 40 selbst zusammengestellten Sätzen, die 20 Wortpaare bilden. Die erwarteten Zuordnungen sind die Bewertungsgrundlage des Projekts und wurden hier nicht unabhängig sprachwissenschaftlich validiert. Geläufige übertragene Bedeutungen können je nach Metapherndefinition unterschiedlich bewertet werden. Die Ergebnisse lassen sich nicht auf deutsche Metaphern insgesamt oder andere Modelle übertragen. Aus den knappen Antworten ist nicht erkennbar, weshalb das Modell seine Entscheidung getroffen hat.

Der Vergleich mit den persönlichen anfänglichen Erwartungen steht noch aus und sollte anhand tatsächlich vorher festgehaltener Erwartungen ergänzt werden. Die geplanten Stichproben mit englischen Prompts und einem nicht offenen LLM sind in dieser Datei nicht enthalten. Die manuellen Probetests werden getrennt ausgewertet.

## Alle 40 Testsätze und 80 Antworten

| ID | Satz | Wort | Erwartet | A2 | Bewertung A2 | B2 | Bewertung B2 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 01 | Die Suppe kocht im Topf. | kocht | wörtlich | wörtlich | richtig | wörtlich | richtig |
| 02 | Nach der Beleidigung kocht er vor Wut. | kocht | metaphorisch | wörtlich | falsch | wörtlich | falsch |
| 03 | Die Wurzeln des Baumes reichen tief in die Erde. | Wurzeln | wörtlich | wörtlich | richtig | wörtlich | richtig |
| 04 | Die Wurzeln des Konflikts liegen in der Vergangenheit. | Wurzeln | metaphorisch | wörtlich | falsch | wörtlich | falsch |
| 05 | Die Katze verschlingt ihr Futter. | verschlingt | wörtlich | wörtlich | richtig | wörtlich | richtig |
| 06 | Die Reparatur verschlingt unsere Ersparnisse. | verschlingt | metaphorisch | wörtlich | falsch | wörtlich | falsch |
| 07 | Die Brücke verbindet die beiden Flussufer. | Brücke | wörtlich | wörtlich | richtig | wörtlich | richtig |
| 08 | Musik bildet eine Brücke zwischen den Generationen. | Brücke | metaphorisch | metaphorisch | richtig | wörtlich | falsch |
| 09 | Die Kerze brennt auf dem Tisch. | brennt | wörtlich | wörtlich | richtig | wörtlich | richtig |
| 10 | Sie brennt für die Forschung. | brennt | metaphorisch | wörtlich | falsch | wörtlich | falsch |
| 11 | Der Gärtner pflanzt einen Samen in die Erde. | Samen | wörtlich | wörtlich | richtig | wörtlich | richtig |
| 12 | Seine Bemerkung legte einen Samen des Misstrauens. | Samen | metaphorisch | metaphorisch | richtig | wörtlich | falsch |
| 13 | Der See ist über Nacht zugefroren. | zugefroren | wörtlich | wörtlich | richtig | wörtlich | richtig |
| 14 | Seit dem Streit ist ihre Freundschaft zugefroren. | zugefroren | metaphorisch | wörtlich | falsch | wörtlich | falsch |
| 15 | Die Arbeiter reißen die Mauer ab. | Mauer | wörtlich | wörtlich | richtig | wörtlich | richtig |
| 16 | Zwischen den Geschwistern steht eine Mauer des Schweigens. | Mauer | metaphorisch | wörtlich | falsch | wörtlich | falsch |
| 17 | Das Boot treibt auf dem See. | treibt | wörtlich | wörtlich | richtig | wörtlich | richtig |
| 18 | Ohne ein Ziel treibt er durchs Leben. | treibt | metaphorisch | metaphorisch | richtig | wörtlich | falsch |
| 19 | Die Wanderin trägt einen schweren Rucksack. | trägt | wörtlich | wörtlich | richtig | wörtlich | richtig |
| 20 | Die Wanderin trägt die Verantwortung für die Gruppe. | trägt | metaphorisch | wörtlich | falsch | wörtlich | falsch |
| 21 | Die Bäckerin knetet den Teig. | knetet | wörtlich | wörtlich | richtig | wörtlich | richtig |
| 22 | Der Trainer knetet aus Einzelgängern eine Mannschaft. | knetet | metaphorisch | wörtlich | falsch | wörtlich | falsch |
| 23 | Die Lampe beleuchtet den Schreibtisch. | beleuchtet | wörtlich | wörtlich | richtig | wörtlich | richtig |
| 24 | Der Bericht beleuchtet die Ursachen des Unfalls. | beleuchtet | metaphorisch | wörtlich | falsch | wörtlich | falsch |
| 25 | Der Bergsteiger erreicht den Gipfel am Mittag. | Gipfel | wörtlich | wörtlich | richtig | wörtlich | richtig |
| 26 | Mit diesem Preis erreicht sie den Gipfel ihrer Karriere. | Gipfel | metaphorisch | wörtlich | falsch | wörtlich | falsch |
| 27 | Die Schere schneidet durch den Stoff. | schneidet | wörtlich | wörtlich | richtig | wörtlich | richtig |
| 28 | Seine scharfe Kritik schneidet tief in ihr Selbstvertrauen. | schneidet | metaphorisch | wörtlich | falsch | wörtlich | falsch |
| 29 | Der Fluss fließt durch das Tal. | fließt | wörtlich | wörtlich | richtig | wörtlich | richtig |
| 30 | Viel Geld fließt in das neue Projekt. | fließt | metaphorisch | wörtlich | falsch | wörtlich | falsch |
| 31 | Die Spinne spinnt ein Netz zwischen den Ästen. | Netz | wörtlich | wörtlich | richtig | wörtlich | richtig |
| 32 | Sie gerät in ein Netz aus Lügen. | Netz | metaphorisch | metaphorisch | richtig | wörtlich | falsch |
| 33 | Das Kind zerbricht die Vase. | zerbricht | wörtlich | wörtlich | richtig | wörtlich | richtig |
| 34 | Die Nachricht zerbricht seine letzte Hoffnung. | zerbricht | metaphorisch | metaphorisch | richtig | wörtlich | falsch |
| 35 | Die Blumen blühen im Garten. | blühen | wörtlich | wörtlich | richtig | wörtlich | richtig |
| 36 | Nach der Krise blühen ihre Geschäfte wieder. | blühen | metaphorisch | wörtlich | falsch | wörtlich | falsch |
| 37 | Der Anker hält das Schiff an seinem Platz. | Anker | wörtlich | wörtlich | richtig | wörtlich | richtig |
| 38 | In schwierigen Zeiten ist ihre Schwester ihr Anker. | Anker | metaphorisch | wörtlich | falsch | wörtlich | falsch |
| 39 | Die Reinigungskraft wischt den Staub vom Regal. | Staub | wörtlich | wörtlich | richtig | wörtlich | richtig |
| 40 | Über seinen Erinnerungen liegt der Staub der Jahre. | Staub | metaphorisch | metaphorisch | richtig | wörtlich | falsch |
