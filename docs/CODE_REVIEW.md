# Code Review & Architecture Highlights — `dtl.asm`

*Code review / architecture summary generated with Google Gemini*

`dtl.asm` (*Display Tape Labels*) is a comprehensive, 2,800+ line IBM mainframe assembler utility (`AMODE 24` / `RMODE 24`) designed to inspect, position, and dump magnetic tape volumes at the low-level I/O layer (`EXCP` / Channel Command Words). Written by Christian Kulovits, it exemplifies clean, traditional MVS systems programming style.

---

## 1. Environment, Authorization & Dual Operating Mode

### Controlled APF & JFCB Handling (`TESTAUTH` & `OPEN TYPE=J`)
* At startup, `DTL` verifies **APF authorization** via `TESTAUTH FCTN=1`.
* If `LABEL=(..,BLP)` (*Bypass Label Processing*) was omitted on the `IEFRDER` DD statement in JCL, and APF authorization is active, the utility dynamically sets the `JFCBLP` bit in the Job File Control Block (`RDJFCB` / `OPEN TYPE=J`) to enable raw physical inspection starting at `VOL1`. If neither `BLP` nor APF is available, it terminates cleanly with a console message and `RC=12`.

### Seamless Switching Between TSO and MVS Console (`EXTRACT`)
* Using `EXTRACT FIELDS=(COMM,TSO)`, `DTL` automatically detects its runtime environment:
  * **Interactive TSO Mode:** Communicates directly with the TSO terminal via `TPUT` and `TGET`.
  * **Started Task / Batch Mode:** Waits on the communication ECB (`COMECBPT`) for MVS system console commands (`MODIFY` / `F` and `STOP` / `P` via `CIB` / `QEDIT`) and routes formatted responses back to the originating console using Multi-Line WTO (`MLWTO`) with `CONSID`.
* Also supports the `NOMOUNT` startup parameter to test command syntax without allocating a physical tape drive.

---

## 2. TSO Command Parser & Macro Architecture

### Standardized Command Parsing (`IKJSCAN` & `IKJPARS`)
* Rather than writing custom character-by-character input parsers, `DTL` integrates standard TSO/E parse services (**`IKJSCAN`** and **`IKJPARS`**) backed by dedicated Parameter Control Lists (`PCLREAD`, `PCLCNT`, `PCLDISP`).
* This provides intuitive command aliases (`DISPLAY` / `DIS` / `D`, `READ` / `R`, `REREAD` / `RR`, `REWIND` / `REW`, `UNLOAD` / `UNL` / `U`), range specifications (`LABEL(1:5)`), and a built-in multi-line console help screen (`?`).

### Modular Internal Macros for I/O, Conversion & Output
* Custom assembler macros encapsulate repetitive systems programming patterns cleanly:
  * **`IOREQ`:** Drives `EXCP` tape requests (`TPREQ`) with dynamic End-of-Data routing (`DCBEODA`) when Tape Marks (`TM`) are encountered.
  * **`MWTO` & `SYSPRINT`:** Coordinate simultaneous output to the requesting console/terminal and the `SYSPRINT` dataset with ASA carriage control.
  * **`NUMS` & `HEX`:** Convert binary counters and storage areas (including physical Block IDs) for formatted hex and character dumps.

---

## 3. Low-Level Tape I/O & Automatic Label Recognition

### Direct Channel Program Control (`EXCP` / `CCW`)
* Executes raw physical tape operations via Channel Command Words: forward- and back-spacing by block (`FSPB` / `BSPB`) or file/Tape Mark (`FSPF` / `BSPF`), rewinding (`REWIND`), unloading (`UNLOAD`), forward reading (`READ`), backward reading (`RREAD`), and sensing physical cartridge Block IDs (`CCWRBID`).
* Calculates the exact physical block length after every read directly from the residual byte count in the Channel Status Word (`IOBCSW+5`).

### Automatic Tape Format Detection (`GETVOL` & `NL2SL`)
* Upon opening a volume, `GETVOL` reads the initial record and automatically distinguishes **IBM Standard Labels (`SL` with `VOL1`)**, **ANSI Labels (`AL`)**, **Unlabeled tapes (`NL`)**, and empty volumes.
* The `NL2SL` helper accurately translates physical Data Set Sequence Numbers on standard-labeled tapes into logical `HDR`, `DATA`, and `EOF` label sections.
