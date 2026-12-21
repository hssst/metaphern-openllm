# Testsätze

Der Datensatz umfasst 40 eigens für dieses Projekt zusammengestellte deutsche Sätze: 20 mit wörtlicher und 20 mit metaphorischer Wortverwendung. Die erwarteten Zuordnungen wurden von mir geprüft.

Die Sätze bilden 20 Paare mit jeweils demselben untersuchten Wort. In den deutschen Haupttests wurden alle 40 Testsätze gemeinsam in gemischter Reihenfolge über die Browseroberfläche von KI-connect an Mistral Small 4 übermittelt.

Die Tests wurden innerhalb derselben Chat-Sitzung durchgeführt. Das Modell wurde ausdrücklich angewiesen, vorherige Nachrichten nicht zu berücksichtigen und jeden Satz unabhängig zu bewerten.

Die erwarteten Zuordnungen und Begründungen dienen ausschließlich der Auswertung und wurden dem Modell nicht als Teil des Testdatensatzes übermittelt.

Die Sätze der beiden Probetests, die zugleich als gelöste Beispiele in den Prompts mit Beispielen verwendet wurden, gehören nicht zu diesem Datensatz.

## Begründung der Datenauswahl

Durch die Satzpaare wird dasselbe Wort in unterschiedlichen Zusammenhängen untersucht. Damit lässt sich prüfen, ob das Modell den Kontext berücksichtigt, statt ein Wort grundsätzlich als wörtlich oder metaphorisch einzuordnen.

Die Auswahl enthält Substantive und Verben sowie verschiedene Bedeutungsbereiche, beispielsweise Natur, Gefühle, Beziehungen und wirtschaftliche Vorgänge. Einige metaphorische Formulierungen sind alltäglich, andere ungewöhnlicher oder poetisch.

Die gleich große Anzahl beider Kategorien erleichtert den Vergleich. Ein Modell, das immer „wörtlich“ antwortet, erreicht bereits 50 % richtige Antworten. Deshalb werden die Ergebnisse zusätzlich getrennt nach wörtlichen und metaphorischen Fällen ausgewertet.

Die kurzen Einzelsätze ermöglichen eine überschaubare Untersuchung. Sie bilden jedoch nicht die gesamte Vielfalt metaphorischer Sprache ab.

## Grundlage der Zuordnung

- Wörtlich: Das untersuchte Wort bezeichnet im Satz einen konkreten Vorgang oder Gegenstand in seiner körperlichen Bedeutung.
- Metaphorisch: Eine Bedeutung wird auf einen anderen Bereich übertragen, beispielsweise wenn Verantwortung als tragbare Last beschrieben wird.

Diese Kriterien bilden die Arbeitsdefinition für den vorliegenden Datensatz. Die vor dem Experiment festgelegten Zuordnungen wurden für die Auswertung nicht verändert.

## Datensatz

| ID | Satz | Wort | Erwartete Zuordnung | Begründung |
| --- | --- | --- | --- | --- |
| 01 | Die Suppe kocht im Topf. | kocht | wörtlich | Die Flüssigkeit wird bis zum Sieden erhitzt. |
| 02 | Nach der Beleidigung kocht er vor Wut. | kocht | metaphorisch | Starke Wut wird als kochende Flüssigkeit beschrieben. |
| 03 | Die Wurzeln des Baumes reichen tief in die Erde. | Wurzeln | wörtlich | Gemeint sind die Pflanzenteile im Boden. |
| 04 | Die Wurzeln des Konflikts liegen in der Vergangenheit. | Wurzeln | metaphorisch | Ursachen werden als Wurzeln dargestellt. |
| 05 | Die Katze verschlingt ihr Futter. | verschlingt | wörtlich | Die Katze frisst das Futter schnell. |
| 06 | Die Reparatur verschlingt unsere Ersparnisse. | verschlingt | metaphorisch | Hohe Kosten werden als Fressen dargestellt. |
| 07 | Die Brücke verbindet die beiden Flussufer. | Brücke | wörtlich | Gemeint ist ein Bauwerk über dem Fluss. |
| 08 | Musik bildet eine Brücke zwischen den Generationen. | Brücke | metaphorisch | Verständigung wird als verbindendes Bauwerk dargestellt. |
| 09 | Die Kerze brennt auf dem Tisch. | brennt | wörtlich | Die Kerze hat eine Flamme. |
| 10 | Sie brennt für die Forschung. | brennt | metaphorisch | Begeisterung wird als Feuer beschrieben. |
| 11 | Der Gärtner pflanzt einen Samen in die Erde. | Samen | wörtlich | Gemeint ist ein Pflanzensamen. |
| 12 | Seine Bemerkung legte einen Samen des Misstrauens. | Samen | metaphorisch | Beginnendes Misstrauen wird als wachsender Samen dargestellt. |
| 13 | Der See ist über Nacht zugefroren. | zugefroren | wörtlich | Auf dem Wasser hat sich Eis gebildet. |
| 14 | Seit dem Streit ist ihre Freundschaft zugefroren. | zugefroren | metaphorisch | Eine erstarrte Beziehung wird als gefrorenes Gewässer dargestellt. |
| 15 | Die Arbeiter reißen die Mauer ab. | Mauer | wörtlich | Gemeint ist eine gebaute Wand. |
| 16 | Zwischen den Geschwistern steht eine Mauer des Schweigens. | Mauer | metaphorisch | Fehlende Verständigung wird als trennende Wand beschrieben. |
| 17 | Das Boot treibt auf dem See. | treibt | wörtlich | Das Boot bewegt sich auf dem Wasser ohne eigenen Antrieb. |
| 18 | Ohne ein Ziel treibt er durchs Leben. | treibt | metaphorisch | Orientierungsloses Leben wird als Treiben auf Wasser dargestellt. |
| 19 | Die Wanderin trägt einen schweren Rucksack. | trägt | wörtlich | Sie hält und bewegt eine körperliche Last. |
| 20 | Die Wanderin trägt die Verantwortung für die Gruppe. | trägt | metaphorisch | Verantwortung wird als tragbare Last dargestellt. |
| 21 | Die Bäckerin knetet den Teig. | knetet | wörtlich | Sie bearbeitet eine formbare Masse mit den Händen. |
| 22 | Der Trainer knetet aus Einzelgängern eine Mannschaft. | knetet | metaphorisch | Die Entwicklung einer Gruppe wird als Formen von Teig beschrieben. |
| 23 | Die Lampe beleuchtet den Schreibtisch. | beleuchtet | wörtlich | Licht fällt auf einen Gegenstand. |
| 24 | Der Bericht beleuchtet die Ursachen des Unfalls. | beleuchtet | metaphorisch | Das Erklären von Ursachen wird als Beleuchten dargestellt. |
| 25 | Der Bergsteiger erreicht den Gipfel am Mittag. | Gipfel | wörtlich | Gemeint ist die höchste Stelle eines Berges. |
| 26 | Mit diesem Preis erreicht sie den Gipfel ihrer Karriere. | Gipfel | metaphorisch | Der größte berufliche Erfolg wird als Bergspitze dargestellt. |
| 27 | Die Schere schneidet durch den Stoff. | schneidet | wörtlich | Eine Klinge trennt das Material. |
| 28 | Seine scharfe Kritik schneidet tief in ihr Selbstvertrauen. | schneidet | metaphorisch | Eine seelische Verletzung wird als Schnitt dargestellt. |
| 29 | Der Fluss fließt durch das Tal. | fließt | wörtlich | Wasser bewegt sich durch die Landschaft. |
| 30 | Viel Geld fließt in das neue Projekt. | fließt | metaphorisch | Die Weitergabe von Geld wird als fließendes Wasser beschrieben. |
| 31 | Die Spinne spinnt ein Netz zwischen den Ästen. | Netz | wörtlich | Gemeint ist ein Geflecht aus Spinnfäden. |
| 32 | Sie gerät in ein Netz aus Lügen. | Netz | metaphorisch | Zusammenhängende Täuschungen werden als fangendes Netz dargestellt. |
| 33 | Das Kind zerbricht die Vase. | zerbricht | wörtlich | Ein Gegenstand wird in Stücke gebrochen. |
| 34 | Die Nachricht zerbricht seine letzte Hoffnung. | zerbricht | metaphorisch | Der Verlust von Hoffnung wird als Zerbrechen dargestellt. |
| 35 | Die Blumen blühen im Garten. | blühen | wörtlich | Die Pflanzen bilden Blüten. |
| 36 | Nach der Krise blühen ihre Geschäfte wieder. | blühen | metaphorisch | Wirtschaftlicher Erfolg wird als Blühen von Pflanzen beschrieben. |
| 37 | Der Anker hält das Schiff an seinem Platz. | Anker | wörtlich | Gemeint ist die Vorrichtung zum Festhalten eines Schiffes. |
| 38 | In schwierigen Zeiten ist ihre Schwester ihr Anker. | Anker | metaphorisch | Emotionaler Halt wird als Schiffsanker dargestellt. |
| 39 | Die Reinigungskraft wischt den Staub vom Regal. | Staub | wörtlich | Gemeint sind kleine abgelagerte Partikel. |
| 40 | Über seinen Erinnerungen liegt der Staub der Jahre. | Staub | metaphorisch | Verblassende Erinnerungen werden als verstaubte Gegenstände dargestellt. |

## Ergänzende Stichproben

Für die englischen Prompts und den ergänzenden ChatGPT-Test wurden die Testsätze 01–10 verwendet. Diese Auswahl umfasst fünf wörtliche und fünf metaphorische Verwendungen.

Die Sätze und erwarteten Zuordnungen blieben unverändert.

## Grenzen des Datensatzes

Es handelt sich um eine kleine, gezielt zusammengestellte Auswahl und nicht um eine repräsentative Sammlung natürlicher Texte.

Die erwarteten Zuordnungen wurden nicht unabhängig durch mehrere Personen überprüft. Bei geläufigen übertragenen Bedeutungen kann die Einordnung von der verwendeten Metapherndefinition abhängen.

Untersucht wird jeweils ein angegebenes Wort in einem kurzen Satz. Längere Texte, mehrdeutige Kontexte und die selbstständige Suche nach Metaphern werden damit nicht abgedeckt.

Die Ergebnisse gelten zunächst nur für diese Auswahl.
