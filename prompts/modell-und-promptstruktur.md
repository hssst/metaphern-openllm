# Modell und Promptstruktur

## Verwendetes Modell

- Modell: Qwen2.5-VL
- Ollama-Modellkennung: `qwen2.5vl:3b`
- Quantisierung: Q4_K_M
- Nutzung: lokal über Ollama, ausschließlich mit Texteingaben
- Ollama-Version der dokumentierten Testläufe: 0.40.21

Das Modell war bereits lokal verfügbar und konnte auf dem vorhandenen Laptop genutzt werden. Seine Eignung für die Unterscheidung wörtlicher und metaphorischer Wortverwendungen wurde im Experiment untersucht.

Die zusätzliche Bildverarbeitung wurde nicht verwendet. Ein Training oder Finetuning wurde nicht durchgeführt.

## Erkenntnisse aus der Dokumentation

Die Ollama-Promptvorlage des Modells unterscheidet drei Rollen:

- `system`: allgemeine Vorgaben für das Modell
- `user`: Eingabe mit Aufgabenstellung und Testsatz
- `assistant`: Antwort des Modells

Ollama übernimmt die technische Formatierung dieser Rollen. Rollenbezeichnungen und technische Trennzeichen müssen deshalb nicht von Hand in den eigentlichen Prompt geschrieben werden.

Die Modellseite zeigt auch reine Texteingaben ohne Bilder.

## Umsetzung bei den Ollama-Tests

Die Aufgabenstellung, der Satz und das untersuchte Wort wurden gemeinsam als Nutzereingabe übermittelt.

Bei den manuellen Probetests wurde jeweils ein neuer Chat gestartet. Die deutschen Haupttests und die englische Stichprobe erfolgten anschließend automatisiert über die Ollama-Schnittstelle.

Jeder API-Aufruf enthielt eine einzelne `user`-Nachricht mit dem vollständigen Prompt und dem Testsatz. Frühere Nutzereingaben und Modellantworten wurden nicht mitgeschickt. Die Skripte übermittelten keine zusätzliche eigene `system`-Nachricht.

Bei beiden Varianten betrug die Temperatur 0,0001. Modellinformationen, Einstellungen, vollständige Eingaben und Antworten sind in den jeweiligen Testlauf-ZIPs dokumentiert.

## Promptvarianten und Strategie

A1 enthielt eine Anweisung ohne gelöste Beispiele. B1 ergänzte ein wörtliches und ein metaphorisches Beispiel.

Nach Fehlern bei der metaphorischen Verwendung von „Last“ wurden beide Varianten überarbeitet. Ergänzt wurden Definitionen der beiden Kategorien und der Hinweis, das Zielwort im Zusammenhang des ganzen Satzes zu beurteilen.

Die überarbeiteten Varianten heißen:

- A2: Definitionen und Kontexthinweis, ohne Beispiele
- B2: Definitionen und Kontexthinweis, mit zwei gelösten Beispielen

Die Beispiele stehen direkt in der Nutzereingabe. Diese Strategie wird als In-Context Learning bezeichnet. Die Beispiele sollen die gewünschte Zuordnung verdeutlichen; die Modellgewichte werden dabei nicht verändert.

Die Beispielsätze gehören nicht zu den 40 Testsätzen.

Die Erprobung der überarbeiteten Varianten zeigte bei den verwendeten Probesätzen keine Verbesserung. A2 und B2 wurden anschließend für die Haupttests verwendet.

Die Änderungen, ihre Gründe und die Antworten der Erprobung stehen in [Erprobung der Promptvarianten](../chats/prompt-erprobung.md).

## Englische Stichprobe

Für die Testsätze 01–10 wurden englische Fassungen von A2 und B2 verwendet.

Die Aufgabenbeschreibung und Definitionen wurden übersetzt. Die deutschen Testsätze, die deutschen Beispielsätze und die Antwortbegriffe „wörtlich“ und „metaphorisch“ blieben unverändert.

Die Prompts stehen in [Englische Promptvarianten](prompts-englisch.md).

## Ergänzender ChatGPT-Test

Die verwendeten Sammelprompts und Antworten des ergänzenden ChatGPT-Tests sind in einem eigenen [Testprotokoll](../chats/vergleich-chatgpt.md) dokumentiert.

## Quellen

Geprüft am 07.12.2026:

- [Offizielle Modellbeschreibung](https://huggingface.co/Qwen/Qwen2.5-VL-3B-Instruct)
- [Ollama-Modellseite](https://ollama.com/library/qwen2.5vl:3b)
- [Ollama-Promptvorlage](https://ollama.com/library/qwen2.5vl:3b/blobs/a242d8dfdc8f)
