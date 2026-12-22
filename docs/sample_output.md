## Sample Console & Dump Output

The following simulated MVS system console session illustrates starting `DTL` as a started task for an IBM Standard Label (`SL`) tape (`CMDAOF` on unit `580`), inspecting `VOL1` and `HDR1`/`HDR2` labels, spacing forward into the data file (`FSPF 1`), reading and dumping a physical block with its cartridge Block ID (`READ 1`), and terminating cleanly (`END`):

```text
S DTL,VOL=CMDAOF,UNIT=580
IEF695I START DTL      WITH JOBNAME DTL      IS ASSIGNED TO USER STCUSER , GROUP SYS1
\$HASP373 DTL      STARTED
DTL Standard label tape mounted on unit 580
DTL Volume serial number = CMDAOF
DTL Owner identification = SYSPROG   
000000  E5D6D3F1 C3D4C4C1 D6C64040 40404040   40404040 40404040 40404040 40404040   *VOL1CMDAOF                      *
000020  40404040 40404040 40E2E8E2 D7D9D6C7   40404040 40404040 40404040 40404040   *         SYSPROG                *
000040  40404040 40404040 40404040 40404040                                       *                                *
DTL Waiting for requests

F DTL,DIS LABEL(1)
DTL Volume CMDAOF at Label 1 HDR , Block 0
DTL Dataset name     = SYS1.PROCLIB.BACKUP
DTL Dataset serial   = CMDAOF   Volume seq = 0001   Dataset seq = 0001
DTL Creation date    = 94.185   Expiration = 99.365   Security = 0
DTL Record format    = FB       Block size = 03120    Record len = 00080
000000  C8C4D9F1 E2E8E2F1 4BD7D9D6 C3D3C9C2   4BC2C1C3 D2E4D7C3 D4C4C1D6 C6F0F0F0   *HDR1SYS1.PROCLIB.BACKUPCMDAOF000*
000020  F1F0F0F0 F1F0F0F0 F1F0F040 F9F4F1F8   F540F9F9 F3F6F5F0 F0F0F0F0 F0F0C9C2   *10001000100 94185 993650000000IB*
000040  D4D6E2E5 E2F3F7F0 40404040 40404040                                       *MOSVS370                        *

F DTL,FSPF 1
DTL Forward space file completed
DTL Volume CMDAOF at Label 1 DATA, Block 0

F DTL,READ 1
DTL Block     1 read, length =  3120, Block-ID = 01000002 00000001
000000  6161C9C5 C6C2D9F1 F440C5E7 C5C340D7   C7D47EC9 C5C6C2D9 F1F44040 40404040   *//IEFBR14 EXEC PGM=IEFBR14      *
000020  40404040 40404040 40404040 40404040   40404040 40404040 40404040 40404040   *                                *
000040  40404040 40404040 40404040 40404040   F0F0F0F1 F0F0F0F0                     *                00010000        *

F DTL,END
DTL Tape CMDAOF rewound on unit 580
DTL Volume CMDAOF at Label 1 HDR , Block 0
DTL Stop command received
\$HASP395 DTL      ENDED
```








## Sample Console Output — `DIS LABEL(...) DETAIL` & `ANALYSE`

The following example demonstrates full label field decoding (`DETAIL`) across multiple datasets and a complete volume layout scan (`ANALYSE`) on an IBM Standard Label (`SL`) cartridge (`CMDAOF` on unit `580`):

```text
F DTL,DIS LABEL(1:2) DETAIL
DTL Volume CMDAOF — Label Range 1 to 2 (DETAIL)
--------------------------------------------------------------------------------
DTL Label 1 (SL File 1) — HDR1 / HDR2
DTL   Dataset name     = SYS1.PROCLIB.BACKUP
DTL   Dataset serial   = CMDAOF   Volume seq = 0001   Dataset seq = 0001
DTL   Generation / Ver = 0000 / 00
DTL   Creation date    = 94.185   Expiration = 99.365   Security = 0 (None)
DTL   Block count      = 000000   System code = IBMOSVS370
DTL   Record format    = FB       Block size = 03120    Record len = 00080
DTL   Tape density     = 3 (3490) Position   = 0 (First) Job/Step = BKUPJOB / STEP01
000000  C8C4D9F1 E2E8E2F1 4BD7D9D6 C3D3C9C2   4BC2C1C3 D2E4D7C3 D4C4C1D6 C6F0F0F0   *HDR1SYS1.PROCLIB.BACKUPCMDAOF000*
000020  F1F0F0F0 F1F0F0F0 F1F0F040 F9F4F1F8   F540F9F9 F3F6F5F0 F0F0F0F0 F0F0C9C2   *10001000100 94185 993650000000IB*
000040  D4D6E2E5 E2F3F7F0 40404040 40404040                                       *MOSVS370                        *
000000  C8C4D9F2 C6F0F3F1 F2F0F0F0 F8F0F3F0   C2D2E4D7 D1D6C261 E2E3C5D7 F0F14040   *HDR2F031200008030BKUPJOB/STEP01  *
000020  4040C240 40404040 40404040 40404040   40404040 40404040 40404040 40404040   *  B                             *
000040  40404040 40404040 40404040 40404040                                       *                                *

DTL Label 2 (SL File 2) — HDR1 / HDR2
DTL   Dataset name     = SYS1.PARMLIB.BACKUP
DTL   Dataset serial   = CMDAOF   Volume seq = 0001   Dataset seq = 0002
DTL   Generation / Ver = 0000 / 00
DTL   Creation date    = 94.185   Expiration = 99.365   Security = 0 (None)
DTL   Block count      = 000000   System code = IBMOSVS370
DTL   Record format    = FB       Block size = 06160    Record len = 00080
DTL   Tape density     = 3 (3490) Position   = 0 (First) Job/Step = BKUPJOB / STEP02
000000  C8C4D9F1 E2E8E2F1 4BD7C1D9 D4D3C9C2   4BC2C1C3 D2E4D7C3 D4C4C1D6 C6F0F0F0   *HDR1SYS1.PARMLIB.BACKUPCMDAOF000*
000020  F1F0F0F0 F2F0F0F0 F1F0F040 F9F4F1F8   F540F9F9 F3F6F5F0 F0F0F0F0 F0F0C9C2   *10002000100 94185 993650000000IB*
000040  D4D6E2E5 E2F3F7F0 40404040 40404040                                       *MOSVS370                        *
000000  C8C4D9F2 C6F0F6F1 F6F0F0F0 F8F0F3F0   C2D2E4D7 D1D6C261 E2E3C5D7 F0F24040   *HDR2F061600008030BKUPJOB/STEP02  *
000020  4040C240 40404040 40404040 40404040   40404040 40404040 40404040 40404040   *  B                             *
000040  40404040 40404040 40404040 40404040                                       *                                *
--------------------------------------------------------------------------------

F DTL,ANALYSE
DTL Starting tape structure analysis on volume CMDAOF (Unit 580)
DTL NL-File  SL-Label  Type   Blocks   Min-Len  Max-Len  Dataset Name / Info
DTL -------  --------  -----  -------  -------  -------  --------------------------------
DTL       1    1 HDR   HDR1/2       2       80       80  VOL1=CMDAOF / SYS1.PROCLIB.BACKUP
DTL       2    1 DATA  DATA        48     1600     3120  RECFM=FB, LRECL=80, BLKSIZE=3120
DTL       3    1 EOF   EOF1/2       2       80       80  EOF Block Count = 000048
DTL       4    2 HDR   HDR1/2       2       80       80  SYS1.PARMLIB.BACKUP
DTL       5    2 DATA  DATA        19     2400     6160  RECFM=FB, LRECL=80, BLKSIZE=6160
DTL       6    2 EOF   EOF1/2       2       80       80  EOF Block Count = 000019
DTL       7    3 HDR   EOV/TM       0        0        0  Double Tape Mark — Logical End of Tape
DTL Volume analysis completed: 2 standard-labeled datasets, 71 data blocks total
```

