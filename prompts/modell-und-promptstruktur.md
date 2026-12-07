# Modell und Promptstruktur

## Verwendetes Modell

- Modell: Qwen2.5-VL
- Ollama-Modellkennung: qwen2.5vl:3b
- Quantisierung: Q4_K_M
- Nutzung: lokal über Ollama, ausschließlich mit Texteingaben

## Erkenntnisse aus der Dokumentation

Die Ollama-Promptvorlage des Modells unterscheidet drei Rollen:

- system: allgemeine Vorgaben für das Modell
- user: Eingabe mit Aufgabenstellung und Testsatz
- assistant: Antwort des Modells

Ollama übernimmt die technische Formatierung dieser Rollen.
Die Rollenbezeichnungen und technischen Trennzeichen müssen deshalb
nicht von Hand in das Chatfeld geschrieben werden.

Die Modellseite zeigt auch reine Texteingaben ohne Bilder.
Die zusätzliche Bildverarbeitung wird in diesem Projekt nicht genutzt.

## Umsetzung im Projekt

Die Aufgabe, der Satz und das untersuchte Wort werden gemeinsam
als Nutzereingabe eingegeben.

Für jeden Testsatz wird ein neuer Chat gestartet.
Die allgemeinen Einstellungen bleiben bei beiden Promptvarianten gleich.

Bei der Variante mit Beispielen stehen die gelösten Beispiele
direkt in der Nutzereingabe und gehören nicht zu den Testsätzen.

## Quellen

Geprüft am 07.12.2026:

- Offizielle Modellbeschreibung:
  https://huggingface.co/Qwen/Qwen2.5-VL-3B-Instruct
- Ollama-Modellseite:
  https://ollama.com/library/qwen2.5vl:3b
- Ollama-Promptvorlage:
  https://ollama.com/library/qwen2.5vl:3b/blobs/a242d8dfdc8f
