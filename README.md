# MVS DTL — Display Tape Labels & Interactive Tape Utility

**MVS DTL** (*Display Tape Labels*) is a comprehensive, 2,800+ line **HLASM** tape inspection, positioning, and label-analysis utility for IBM MVS / OS/390 / z/OS, written by **Christian Kulovits** in Vienna, Austria.

Operating directly at the **EXCP / Channel Command Word (`CCW`)** level, `DTL` allows systems programmers to inspect, position, dump, and analyze IBM magnetic tape volumes (3420, 3480, 3490, 3590, or virtual tape) both **interactively under TSO** and from an **MVS System Console via `MODIFY` (`F`) commands**.

---

## Key Capabilities

* **Direct Channel-Level Tape I/O (`EXCP` / `CCW`):** Executes raw channel programs for reading blocks, sensing Tape Marks (`TM`), reading physical cartridge Block IDs (`CCWRBID` during `READ` and `ANALYSE`), spacing forward/backward by block (`FSPB` / `BSPB`) or file (`FSPF` / `BSPF`), rewinding, and unloading.
* **Automatic Bypass Label Processing (`RDJFCB` & `OPEN TYPE=J`):** Verifies APF authorization (`TESTAUTH`) and dynamically sets `JFCBLP` in the JFCB if `LABEL=(,BLP)` was omitted in JCL, enabling raw physical inspection starting at `VOL1`.
* **Automatic Volume & Label Recognition (`SL`, `AL`, `NL`):** Detects IBM Standard Labels (`VOL1`/`HDR1`/`HDR2`/`EOF1`/`EOV1`), ANSI Labels, Unlabeled tapes, and empty volumes, translating physical file numbers into logical dataset label sections.
* **Dual Console & TSO Interface (`IKJSCAN` / `IKJPARS`):** Parses subcommands via standard TSO/E parse routines and routes formatted hex/character dumps simultaneously to the requesting MVS console (`MLWTO` with `CONSID`), TSO terminal (`TPUT`), and `SYSPRINT` (with ASA carriage control).
* **Simulation Mode (`NOMOUNT`):** Supports starting with `NOMOUNT` to test command syntax without mounting a physical tape drive.

---

## Supported Subcommands

| Command | Aliases | Description |
| :--- | :--- | :--- |
| `DISPLAY` | `DIS`, `D` | Displays volume information (`VOL1`) or formatted label ranges (`HDR`/`EOF`/`UHL`/`UTL`) with detail or summary options. |
| `READ` | `R` | Skips a specified number of blocks and reads/dumps subsequent physical blocks (including block length from CSW residual count and physical Block ID). |
| `REREAD` | `RR` | Re-reads and dumps the current physical block. |
| `FSPF` / `BSPF` | — | Forward-spaces or backspace-spaces across Tape Marks (files) and reports current tape position. |
| `FSPB` / `BSPB` | — | Forward-spaces or backspace-spaces by physical block count. |
| `ANALYSE` | — | Analyzes tape structure and label layout across the volume. Scans all physical tape files up to the double Tape Mark (Logical EOV), reporting file number, physical cartridge Block ID, block count, min/max block sizes, and the first 12 bytes in hex. |
| `MOUNT` | — | Clears `NOMOUNT` simulation mode and opens the allocated tape drive (`IEFRDER`). |
| `REWIND` | `REW` | Rewinds the tape volume to load point (`VOL1`). |
| `UNLOAD` | `UNL`, `U` | Rewinds and unloads the tape volume. |
| `?` | — | Displays the built-in multi-line command help on the console. |
| `END` / `STOP` / `QUIT` | — | Rewinds the tape, releases storage, closes `SYSPRINT`, and terminates. |

---

## Sample JCL & Console Usage

```jcl
//DTL      PROC VOL=,UNIT=3490
//DTL      EXEC PGM=DTL
//STEPLIB  DD   DISP=SHR,DSN=SYS1.LOCAL.LINKLIB
//SYSPRINT DD   SYSOUT=*
//IEFRDER  DD   DISP=OLD,UNIT=&UNIT,VOL=SER=&VOL,LABEL=(1,BLP)
```

Start from the MVS console and control the tape drive interactively:

```text
S DTL,VOL=CMDAOF
F DTL,DIS VOL
F DTL,DIS LABEL(1:5)
F DTL,FSPF 2
F DTL,READ 3
F DTL,END
```

---

## Repository Structure

```text
mvs-dtl/
├── README.md          # Overview, subcommand reference & sample JCL
├── asm/
│   └── dtl.asm        # HLASM source code (2,826 lines, APF-authorized)
└── jcl/
    └── dtl.jcl        # Job Control Language (assemble, link & run)
```
---

## Author

**Christian Kulovits** — Retired IBM Mainframe Systems Programmer (1979–2014), Vienna, Austria.
