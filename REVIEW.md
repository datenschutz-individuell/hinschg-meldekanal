# Bewusst so entschieden

Was im Review falsch aussieht, aber gewollt ist: mit Grund und Bedingung, unter der es neu zu prüfen ist.

## Zeit-Token mehrfach verwendbar

`portal/common/spam-protection.php`: Ein Zeit-Token gilt 24 Stunden für beliebig viele Formulare, und ein abgelehntes Formular bekommt es unverändert zurück. Ein Bot wartet die Mindestzeit also nur einmal ab.

**Grund:** Ein Einmal-Token bräuchte je Portal eine Liste verbrauchter Tokens, also gespeicherten Zustand. Einen Bot, der für jede Meldung die Seite neu lädt und wartet, hielte er trotzdem nicht auf. Gegen Serien wirken die Drosselung je IP und die Obergrenze je Portal.

**Neu prüfen,** wenn Meldungen mit demselben Token in Serie durchkommen.

## Ablehnungsgrund „zu schnell“ wird genannt

`portal/melden/index.php`, `portal/registrieren/index.php`: Wer zu schnell sendet, liest die Mindestzeit; alle anderen Ablehnungen teilen sich einen allgemeinen Text.

**Grund:** Ohne den Hinweis sendet ein Mensch gleich mehrmals und läuft in die Drosselung je IP (429). Einem Bot verrät der Text nichts Neues: Code und README sind öffentlich.

**Neu prüfen,** wenn das Portal geheime Schwellen bekommt.
