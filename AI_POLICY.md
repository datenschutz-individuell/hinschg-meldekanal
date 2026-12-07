# KI-Richtlinie

Am Portal darf mit KI-Werkzeugen gearbeitet werden. Für solche Beiträge gilt alles aus [Mitwirken](CONTRIBUTING.md) und zusätzlich die auf dieser Seite beschriebenen Regeln. Werden diese Regeln nicht befolgt, führt das oft dazu, dass das Review für Datenschutz individuell zu aufwändig wird. Dann behalten wir uns vor, den PR zu schließen.

## Grundsatz

Verantwortlich ist die Person, die einreicht. Sie hat die KI gesteuert, deren Ergebnis vollständig gelesen und versteht es. Sie kann jede Änderung selbst erklären und begründen. Eine KI reicht nichts ein, kommentiert nichts und pusht nichts von sich aus.

## Warum hier besondere Sorgfalt nötig ist

Über das Portal melden Menschen Missstände, oft mit Risiko für sich selbst. Ein Fehler in Verschlüsselung, Anmeldung oder Zugriffsrechten kann sie bloßstellen. KI-Werkzeuge schreiben solchen Code überzeugend und trotzdem falsch. Deshalb prüft ein Mensch jede Änderung an Verschlüsselung, Schlüsseln, Anmeldung, Sitzungen oder Zugriffsrechten Zeile für Zeile, auch gegen [SECURITY.md](SECURITY.md).

Eine mit KI gefundene Sicherheitslücke wird erst [gemeldet](SECURITY.md#sicherheitslücken-melden), wenn ein Mensch sie nachgewiesen hat. Meldungen ohne Nachweis schließen wir ohne Analyse.

## Bevor ein Pull Request entsteht

- Was die KI liegen lässt, kommt raus: ungenutzter Code, Änderungen außerhalb des Themas, defekte Zeichen.
- Vorhandenes wird genutzt, statt Neues danebenzubauen. Ein Fehlermuster wird überall behoben, nicht nur an der gefundenen Stelle.
- Kommentare erklären den Code, nicht seine Entstehung.
- Eine KI prüft den Code so lange, bis sie keine wichtigen Befunde mehr meldet. Nach jeder nennenswerten Korrektur prüft sie erneut.

## Kennzeichnen

- **Commits** mit KI-Anteil tragen den Trailer `Assisted-by: <Werkzeug>:<Modell>`, etwa `Assisted-by: ClaudeCode:claude-opus-5-5`. Die KI ist keine Mitautorin, darum kein `Co-authored-by`.
- **Pull Requests** bekommen nach den Abschnitten aus [Mitwirken](CONTRIBUTING.md#entwicklung) einen Abschnitt „KI-Einsatz“: welche Werkzeuge und Modelle wofür, welche KI-Prüfungen in wie vielen Runden. Was dabei offen blieb, auch Kleinigkeiten, steht mit Grund unter „Offene Punkte“. Lange Listen kommen zugeklappt in einen `<details>`-Block.
- **Issues und Kommentare**, die eine KI entworfen hat, enden mit `Assisted by <Werkzeug>:<Modell>`.

Hilfe bei Rechtschreibung oder Übersetzung muss nicht gekennzeichnet werden.

## Rechte am Beitrag

Wer einreicht, räumt Rechte nach [Ziffer 6 der Lizenz](LICENSE.md#6-beiträge) ein und versichert, das zu dürfen. Für KI-Ergebnisse heißt das: Kein übernommener fremder Code. Sieht ein Ergebnis aus wie Code aus einem anderen Projekt, darf es so nicht eingereicht werden. Betreffende Code-Abschnitte müssen dann selbst neu geschrieben werden.
