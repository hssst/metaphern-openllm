from pathlib import Path
import re
import csv
import matplotlib.pyplot as plt

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "auswertung"
OUT.mkdir(exist_ok=True)


def lesen(pfad):
    return (ROOT / pfad).read_text(encoding="utf-8")


def referenz_laden():
    referenz = {}

    for zeile in lesen("daten/testsaetze.md").splitlines():
        spalten = [
            s.strip()
            for s in zeile.strip().strip("|").split("|")
        ]

        if len(spalten) == 5 and re.fullmatch(r"\d{2}", spalten[0]):
            nummer, satz, wort, kategorie, _ = spalten

            if nummer in referenz or kategorie not in (
                "wörtlich", "metaphorisch"
            ):
                raise ValueError(f"Ungültige Referenz: {nummer}")

            referenz[nummer] = (satz, wort, kategorie)

    if set(referenz) != {f"{i:02d}" for i in range(1, 41)}:
        raise ValueError("Referenzdatensatz unvollständig")

    return referenz


def antworten_laden(pfad, ueberschrift, ids):
    text = lesen(pfad)
    abschnitte = re.split(r"^## ", text, flags=re.M)

    abschnitt = next(
        a for a in abschnitte
        if a and a.splitlines()[0] == ueberschrift
    )

    block = re.search(
        r"^### (?:Dokumentierte Modellantworten|Vollständige Antwort)"
        r"\s*\n```[^\n]*\n(.*?)\n```",
        abschnitt,
        re.M | re.S
    )

    if not block:
        raise ValueError(f"Antwortblock fehlt: {ueberschrift}")

    antworten = {}

    for zeile in block.group(1).splitlines():
        nummer, kategorie = zeile.strip().split()

        if nummer in antworten or kategorie not in (
            "wörtlich", "metaphorisch"
        ):
            raise ValueError(f"Ungültige Antwort: {zeile}")

        antworten[nummer] = kategorie

    if set(antworten) != ids:
        raise ValueError(
            f"Fehlende oder zusätzliche IDs: {ueberschrift}"
        )

    return antworten


def csv_speichern(name, kopf, zeilen):
    with (OUT / name).open(
        "w", encoding="utf-8-sig", newline=""
    ) as datei:
        writer = csv.writer(datei, delimiter=";")
        writer.writerow(kopf)
        writer.writerows(zeilen)


def diagramm(name, titel, labels, reihen):
    fig, ax = plt.subplots(figsize=(11, 5))
    breite = 0.8 / len(reihen)

    for j, (legende, werte) in enumerate(reihen):
        positionen = [
            i - 0.4 + breite * (j + 0.5)
            for i in range(len(labels))
        ]

        balken = ax.bar(
            positionen, werte, breite, label=legende
        )

        ax.bar_label(balken, fmt="%.1f", padding=3)

    ax.set_xticks(range(len(labels)), labels)
    ax.set_ylim(0, 115)
    ax.set_ylabel("Genauigkeit (%)")
    ax.set_title(titel)

    if len(reihen) > 1:
        ax.legend(loc="lower right")

    fig.tight_layout()
    fig.savefig(OUT / name, dpi=180)
    plt.close(fig)


def main():
    ref = referenz_laden()
    alle = set(ref)
    zehn = {f"{i:02d}" for i in range(1, 11)}

    tests = [
        (
            "A",
            "chats/haupttests-deutsch.md",
            "Test A – Ohne Beispiele",
            alle
        ),
        (
            "B",
            "chats/haupttests-deutsch.md",
            "Test B – Mit Beispielen",
            alle
        ),
        (
            "A-EN",
            "chats/haupttests-englisch.md",
            "Test A-EN – Ohne Beispiele",
            zehn
        ),
        (
            "B-EN",
            "chats/haupttests-englisch.md",
            "Test B-EN – Mit Beispielen",
            zehn
        ),
        (
            "ChatGPT A",
            "chats/vergleich-chatgpt.md",
            "Durchlauf 1 – ohne Beispiele",
            zehn
        ),
        (
            "ChatGPT B",
            "chats/vergleich-chatgpt.md",
            "Durchlauf 2 – mit Beispielen",
            zehn
        ),
    ]

    ergebnisse = []
    fehler = []
    gesamt = []
    woertlich = []
    metaphorisch = []
    gemeinsam = []

    for name, pfad, titel, ids in tests:
        antworten = antworten_laden(pfad, titel, ids)

        korrekt = sum(
            antworten[i] == ref[i][2] for i in ids
        )

        quoten = []

        for kategorie in ("wörtlich", "metaphorisch"):
            gruppe = [
                i for i in ids if ref[i][2] == kategorie
            ]

            quote = 100 * sum(
                antworten[i] == kategorie for i in gruppe
            ) / len(gruppe)

            quoten.append(quote)

        genauigkeit = 100 * korrekt / len(ids)

        vergleich = 100 * sum(
            antworten[i] == ref[i][2] for i in zehn
        ) / len(zehn)

        gesamt.append(genauigkeit)
        woertlich.append(quoten[0])
        metaphorisch.append(quoten[1])
        gemeinsam.append(vergleich)

        ergebnisse.append([
            name,
            len(ids),
            korrekt,
            len(ids) - korrekt,
            genauigkeit,
            *quoten,
            vergleich
        ])

        for i in sorted(ids):
            if antworten[i] != ref[i][2]:
                fehler.append([
                    name, i, *ref[i], antworten[i]
                ])

        print(
            f"{name}: {korrekt}/{len(ids)} "
            f"({genauigkeit:.1f} %)"
        )

    csv_speichern(
        "ergebnisse.csv",
        [
            "Test",
            "Anzahl",
            "Korrekt",
            "Falsch",
            "Genauigkeit (%)",
            "Wörtlich (%)",
            "Metaphorisch (%)",
            "Gemeinsame Stichprobe (%)"
        ],
        ergebnisse
    )

    csv_speichern(
        "fehler.csv",
        ["Test", "ID", "Satz", "Wort", "Erwartet", "Antwort"],
        fehler
    )

    labels = [t[0] for t in tests]

    diagramm(
        "genauigkeit.png",
        "Gesamtgenauigkeit (A und B: 40 Sätze; sonst 10)",
        labels,
        [("Gesamt", gesamt)]
    )

    diagramm(
        "kategorien.png",
        "Genauigkeit nach Wortverwendung",
        labels,
        [
            ("Wörtlich", woertlich),
            ("Metaphorisch", metaphorisch)
        ]
    )

    diagramm(
        "vergleich.png",
        "Vergleich der gemeinsamen Testsätze 01–10",
        labels,
        [("Gemeinsame Stichprobe", gemeinsam)]
    )


if __name__ == "__main__":
    main()
