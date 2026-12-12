"""Berechnet Trefferquoten aus den gespeicherten Ollama-Testlauf-ZIPs.

Benötigt Python 3, keine zusätzlichen Bibliotheken.
Startet keine Modellanfragen und verändert keine Dateien.
"""

import json
import sys
import zipfile
from pathlib import Path


def evaluate(path):
    with zipfile.ZipFile(path) as archive:
        if archive.testzip() is not None:
            raise ValueError("Beschädigte ZIP-Datei")

        files = {}
        for name in archive.namelist():
            if name.endswith(".json"):
                key = Path(name).name
                if key in files:
                    raise ValueError("Doppelter Dateiname: " + key)

                files[key] = json.loads(
                    archive.read(name).decode("utf-8-sig")
                )

    metadata = files["laufdaten.json"]
    dataset = metadata["dataset"]

    if not dataset or len({s["id"] for s in dataset}) != len(dataset):
        raise ValueError("Leerer Datensatz oder doppelte Satznummern")

    print("\nTestlauf:", Path(path).name)

    for variant in metadata["prompt_templates"]:
        results = []

        for item in dataset:
            expected = item["expected"]

            if expected not in ("wörtlich", "metaphorisch"):
                raise ValueError("Unbekannte erwartete Zuordnung")

            key = item["id"] + "-" + variant + "-antwort.json"

            if key not in files:
                raise ValueError("Fehlende Antwort: " + key)

            response = files[key]

            if response.get("done") is not True:
                raise ValueError("Unvollständige Antwort: " + key)

            answer = response["message"]["content"].strip()
            results.append((expected, answer))

        print("\nVariante:", variant)

        for category in ("gesamt", "wörtlich", "metaphorisch"):
            selected = [
                result for result in results
                if category == "gesamt" or result[0] == category
            ]

            correct = sum(
                expected == answer for expected, answer in selected
            )
            total = len(selected)

            rate = (
                f"{100 * correct / total:.1f} %"
                if total else "nicht vorhanden"
            )

            print(f"{category}: {correct}/{total} richtig ({rate})")

        invalid = sum(
            answer not in ("wörtlich", "metaphorisch")
            for _, answer in results
        )

        print("Antworten außerhalb des Formats:", invalid)


if __name__ == "__main__":
    if len(sys.argv) < 2:
        raise SystemExit(
            "Aufruf: python code/auswerten.py PFAD_ZUR_ZIP [...]"
        )

    for filename in sys.argv[1:]:
        evaluate(filename)
