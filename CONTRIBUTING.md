# Mitwirken

Beiträge sind willkommen: Code, Tests, Texte, Übersetzungen, Fehlerberichte und Ideen. Wer mitwirkt, folgt dem [Verhaltenskodex](CODE_OF_CONDUCT.md).

## Vorher absprechen

Größere Änderungen bitte erst als [Issue](https://github.com/datenschutz-individuell/hinschg-meldekanal/issues) beschreiben, bevor ein Pull Request entsteht – so arbeitet niemand an etwas, das nicht übernommen wird.

## Entwicklung

Aufbau, Installation und Tests stehen in der [README](README.md), Verfahren und Risiken der Verschlüsselung in [SECURITY.md](SECURITY.md). Beiträge mit KI-Werkzeugen folgen zusätzlich der [KI-Richtlinie](AI_POLICY.md).

### Code

- **Code passt zum bestehenden Aufbau.** Er folgt [SOLID](https://de.wikipedia.org/wiki/Prinzipien_objektorientierten_Designs#SOLID-Prinzipien), wo das hilft, und bleibt so einfach wie möglich ([KISS](https://de.wikipedia.org/wiki/KISS-Prinzip)).
- **Tests decken die echten Risiken und wahrscheinliche Grenzfälle ab**, nicht jeden denkbaren.
- **Kommentare sagen, warum, und nur dort, wo der Code es nicht kann.**
- **Sprache:** Code-Kommentare und Dateinamen englisch. Deutsch bleiben öffentliche URL-Pfade (`/melden/`, `/team/` …) und Texte für Menschen (Oberfläche, README, Commit-Texte).
- **Doku im selben Pull Request nachziehen**, in kurzen Sätzen und einfachen Worten.
- **Datendateien:** Neue Text- und Protokolldateien beginnen mit einer `#`-Zeile, die die Felder nennt.
- **Lizenzkopf:** Jede neue Datei trägt einen SPDX-Kopf (siehe bestehende Dateien); was keinen tragen kann, deckt [REUSE.toml](REUSE.toml) ab.
- **Fremdbestandteile:** Das Portal soll möglichst ohne fremde Bibliotheken und Frameworks auskommen. Jede neue Bibliothek braucht eine ausführliche Begründung im Pull Request: wozu das Portal sie braucht, warum vorhandener Code es nicht leistet, wie gut sie gepflegt ist, was ihre Sicherheitsmeldungen zeigen, und dass ihre Lizenz den Einsatz im Portal erlaubt. Wer eine Bibliothek aufnimmt, aktualisiert oder entfernt, zieht [sbom.cdx.json](sbom.cdx.json) und [REUSE.toml](REUSE.toml) nach.

### Commits und Pull Requests

1. **Ein Thema je Pull Request.** Ein gemischter Pull Request lässt sich kaum sauber prüfen.
2. **Eine Sache je Commit**, jeder für sich lauffähig. Korrekturen in den Commit falten, zu dem sie gehören; keine fixup- oder squash-Commits im Pull Request.
3. **Der Commit-Text fasst die Änderung knapp zusammen**, mit dem Kontext, der das Warum trägt.
4. **Tests vor jedem Pull Request** zum geänderten Bereich fahren (`tests/*-test.sh`, ohne Abhängigkeiten außer PHP). Die CI fährt alle, dazu `php -l`, Shellcheck und REUSE. Der Browser-Test `tests/e2e/portal-e2e.mjs` braucht ein laufendes Portal und läuft von Hand.
5. **Die Beschreibung erklärt die Änderung**, in dieser Folge:
   1. Kontext: welcher Teil des Portals betroffen ist und wie er heute arbeitet.
   2. Problem: was schiefgeht, für wen, und das Issue dazu.
   3. Lösung: ein Teil je Commit, mit der Doku, die er ändert. Brüche deutlich benennen.
   4. Erwogene Alternativen: Vor- und Nachteile jeder, und warum sie nicht gewählt wurde.
   5. Prüfung: welche Tests liefen. Geändertes Verhalten zusätzlich im laufenden Portal prüfen, überall, wo die Änderung wirkt.
   6. Offene Punkte: Grenzen, was fehlt, noch offene Befunde.

   Den Diff nicht Datei für Datei nacherzählen.
6. **Fertig heißt CI grün.** Ein Pull Request wird erst geprüft, wenn alle Prüfungen grün sind, und erst nach einer Prüfung übernommen.

## Lizenz

Das Portal steht unter einer [eigenen Lizenz](LICENSE.md) ([English](LICENSE.en.md)); die Rechte daran liegen beim Urheber, der es auch gegen Entgelt lizenziert. Ein Beitrag ist deshalb ein Geschenk: Wer einen Pull Request stellt, räumt dem Urheber die Rechte nach Ziffer 6 der Lizenz ein. Wer das nicht möchte, sagt es bitte vorher. Wer mitgewirkt hat, steht in [CONTRIBUTORS.md](CONTRIBUTORS.md).

## Sicherheitslücken

Nicht als öffentliches Issue melden, sondern wie in [SECURITY.md](SECURITY.md#sicherheitslücken-melden) beschrieben.
