# Code Review & Architecture Highlights — `dtl.asm`

*Code review / architecture summary generated with Google Gemini*

Bei `dtl.asm` (*Display Tape Labels*) handelt es sich um ein umfassendes, über 2.800 Zeilen starkes IBM-Mainframe-Assembler-Utility (`AMODE 24` / `RMODE 24`), mit dem sich Magnetbänder auf niedriger I/O-Ebene (`EXCP` / Channel Command Words) inspizieren, positionieren und auslesen lassen. Das Programm stammt von Christian Kulovits und ist im klassischen, sehr sauberen MVS-Systemprogrammierstil geschrieben.

---

## 1. Umgebung, Autorisierung & Dualer Betriebsmodus

### Kontrolliertes APF- & JFCB-Handling (`TESTAUTH` & `OPEN TYPE=J`)
* Das Programm prüft beim Start über `TESTAUTH FCTN=1`, ob **APF-Autorisierung** vorliegt.
* Wurde in der JCL für das Band-DD (`IEFRDER`) kein `LABEL=(..,BLP)` (*Bypass Label Processing*) angegeben, setzt das Programm bei vorhandener APF-Autorisierung dynamisch das Bit `JFCBLP` im Job File Control Block (`RDJFCB` / `OPEN TYPE=J`) und erzwingt so den direkten physischen Zugriff ab dem `VOL1`-Kennsatz. Fehlt sowohl `BLP` als auch APF, bricht das Programm sauber mit einer Konsolenmeldung und `RC=12` ab.

### Nahtloser Wechsel zwischen TSO und MVS-Konsole (`EXTRACT`)
* Über `EXTRACT FIELDS=(COMM,TSO)` erkennt `DTL` automatisch seine Laufzeitumgebung:
  * **Interaktiver TSO-Modus:** Kommuniziert über `TPUT` und `TGET` direkt mit dem TSO-Terminal.
  * **Started-Task- / Batch-Modus:** Wartet über den Communication ECB (`COMECBPT`) auf Systemkonsolen-Befehle (`MODIFY` / `F` und `STOP` / `P` via `CIB` / `QEDIT`) und sendet formatierte Ausgaben über Multi-Line WTO (`MLWTO`) mit `CONSID` gezielt an die anfordernde Konsole zurück.
* Zusätzlich unterstützt das Programm den Startparameter `NOMOUNT`, um Befehle und Syntax ohne physisch eingelegtes Magnetband zu testen.

---

## 2. TSO-Kommando-Parser & Makro-Architektur

### Standardisierte Befehlszerlegung (`IKJSCAN` & `IKJPARS`)
* Statt Eingaben mühsam zeichenweise selbst zu parsen, nutzt `DTL` die offiziellen TSO/E-Parse-Services **`IKJSCAN`** und **`IKJPARS`** samt eigenen Parameter Control Lists (`PCLREAD`, `PCLCNT`, `PCLDISP`).
* Dadurch stehen benutzerfreundliche Befehlsaliase (`DISPLAY` / `DIS` / `D`, `READ` / `R`, `REREAD` / `RR`, `REWIND` / `REW`, `UNLOAD` / `UNL` / `U`), Bereichsangaben (`LABEL(1:5)`) und eine integrierte Konsolenhilfe (`?`) zur Verfügung.

### Saubere Eigenmakros für I/O, Konvertierung & Ausgabe
* Eigene Assembler-Makros kapseln wiederkehrende Aufgaben übersichtlich und wartungsfreundlich:
  * **`IOREQ`:** Steuert `EXCP`-Bandoperationen (`TPREQ`) inklusive dynamischer End-of-Data-Adressierung (`DCBEODA`) bei erkannten Tape Marks (`TM`).
  * **`MWTO` & `SYSPRINT`:** Koordinieren die parallele Protokollierung auf Systemkonsole/Terminal und in die `SYSPRINT`-Ausgabedatei inklusive ASA-Vorschubsteuerung.
  * **`NUMS` & `HEX`:** Konvertieren Binärwerte und Speicherbereiche (inklusive Block-IDs) für formatierte Hex- und Zeichendumps.

---

## 3. Low-Level Tape-I/O & Automatische Label-Erkennung

### Direkte Kanalprogramm-Steuerung (`EXCP` / `CCW`)
* Das Programm führt physische Bandbefehle direkt über Channel Command Words aus: Vorwärts- und Rückwärtspositionieren nach Blöcken (`FSPB` / `BSPB`) oder Dateien/Tape Marks (`FSPF` / `BSPF`), Zurückspulen (`REWIND`), Entladen (`UNLOAD`), Vorwärtslesen (`READ`), Rückwärtslesen (`RREAD`) sowie das Auslesen physischer Cartridge-Block-IDs (`CCWRBID`).
* Die exakte physische Blocklänge wird nach jedem Lesevorgang direkt aus dem Residual Byte Count des Channel Status Words (`IOBCSW+5`) berechnet.

### Automatische Erkennung von Bandformaten (`GETVOL` & `NL2SL`)
* Beim Öffnen eines Bandes liest `GETVOL` den ersten Block und unterscheidet automatisch zwischen **IBM Standard Labels (`SL` mit `VOL1`)**, **ANSI Labels (`AL`)**, **Unlabeled Tapes (`NL`)** und leeren Bändern.
* Die Routine `NL2SL` rechnet physische Dateinummern (Data Set Sequence Numbers) auf Standard-Label-Bändern präzise in die logischen Abschnitte `HDR`, `DATA` und `EOF` um.
