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

The following simulated MVS console session shows the exact output format produced by **MVS DTL v2.1** for `DIS LABEL(1:2) DETAIL` (decoding all `HDR1`/`HDR2` and `EOF1`/`EOF2` fields) followed by `ANALYSE`:

```text
F DTL,DIS LABEL(1:2) DETAIL
DTL  Display Tape Labels           
DTL, by Christian Kulovits 1994     Version 2.1    22/12/2026  20:07:15
HDR1   Data Set Identifier: SYS1.PROCLIB.BACKUP
       Data Set Serial Number: CMDAOF   Volume Sequence Number: 0001
       Data Set Sequence Number: 0001
       Generation Number: 0000   Version Number: 00
       Creation Date: 1994.185   Expiration Date: 1999.365
       Data Set Security: 0   Block Count: 000000
       System Code: IBMOSVS370   
HDR2   Record Format: FB   Block Length: 03120  Record Length: 00080
       Tape Densitiy: 3
       Data Set Position: 0
       Job/Job Step Identification: BKUPJOB /STEP01  
       Tape Recording Technique:   
       Checkpoint Data Set Identifier:  
EOF1   Data Set Identifier: SYS1.PROCLIB.BACKUP
       Data Set Serial Number: CMDAOF   Volume Sequence Number: 0001
       Data Set Sequence Number: 0001
       Generation Number: 0000   Version Number: 00
       Creation Date: 1994.185   Expiration Date: 1999.365
       Data Set Security: 0   Block Count: 000048
       System Code: IBMOSVS370   
EOF2   Record Format: FB   Block Length: 03120  Record Length: 00080
       Tape Densitiy: 3
       Data Set Position: 0
       Job/Job Step Identification: BKUPJOB /STEP01  
       Tape Recording Technique:   
       Checkpoint Data Set Identifier:  
HDR1   Data Set Identifier: SYS1.PARMLIB.BACKUP
       Data Set Serial Number: CMDAOF   Volume Sequence Number: 0001
       Data Set Sequence Number: 0002
       Generation Number: 0000   Version Number: 00
       Creation Date: 1994.185   Expiration Date: 1999.365
       Data Set Security: 0   Block Count: 000000
       System Code: IBMOSVS370   
HDR2   Record Format: FB   Block Length: 06160  Record Length: 00080
       Tape Densitiy: 3
       Data Set Position: 0
       Job/Job Step Identification: BKUPJOB /STEP02  
       Tape Recording Technique:   
       Checkpoint Data Set Identifier:  
EOF1   Data Set Identifier: SYS1.PARMLIB.BACKUP
       Data Set Serial Number: CMDAOF   Volume Sequence Number: 0001
       Data Set Sequence Number: 0002
       Generation Number: 0000   Version Number: 00
       Creation Date: 1994.185   Expiration Date: 1999.365
       Data Set Security: 0   Block Count: 000019
       System Code: IBMOSVS370   
EOF2   Record Format: FB   Block Length: 06160  Record Length: 00080
       Tape Densitiy: 3
       Data Set Position: 0
       Job/Job Step Identification: BKUPJOB /STEP02  
       Tape Recording Technique:   
       Checkpoint Data Set Identifier:  
--------------------------- Bottom of data ---------------------------

F DTL,ANALYSE
DTL  Display Tape Labels           
DTL, by Christian Kulovits 1994     Version 2.1    22/12/2026  20:07:42
       Standard Label Tape mounted on Unit 580
VOL1   Volume Serial Number: CMDAOF
       Owner Name and Address Code: SYSPROG       
HDR1   Data Set Identifier: SYS1.PROCLIB.BACKUP
HDR2   Record Format: FB   Block Length: 03120  Record Length: 00080
TM     Tapemark sensed after Block: 48          
EOF1   Data Set Identifier: SYS1.PROCLIB.BACKUP
       Data Set Security: 0   Block Count: 000048
HDR1   Data Set Identifier: SYS1.PARMLIB.BACKUP
HDR2   Record Format: FB   Block Length: 06160  Record Length: 00080
TM     Tapemark sensed after Block: 19          
EOF1   Data Set Identifier: SYS1.PARMLIB.BACKUP
       Data Set Security: 0   Block Count: 000019
   Logical End of Volume reached
   Label summary
       HDR1: 2       HDR2: 2       UHLx: 0      
       EOF1: 2       EOF2: 2       UTLx: 0      
       EOV1: 0       EOV2: 0      
--------------------------- Bottom of data ---------------------------




F DTL,ANALYSE
DTL  Display Tape Labels           
DTL, by Christian Kulovits 1994     Version 2.1    22/12/2026  20:12:30
ANA   File  Block Id  Blocks   Max   Min    12 Bytes of 1st Block
         1  01000000       3     80    80   E5D6D3F1 C3D4C4C1 D6C64040
         2  01000004      48   3120  1600   6161C9C5 C6C2D9F1 F440C5E7
         3  01000035       2     80    80   C5D6C6F1 E2E8E2F1 4BD7D9D6
         4  01000038       2     80    80   C8C4D9F1 E2E8E2F1 4BD7C1D9
         5  0100003B      19   6160  2400   6161E2E8 E2E4E3F1 40C4C440
         6  0100004F       2     80    80   C5D6C6F1 E2E8E2F1 4BD7C1D9
            01000052  Logical end of volume reached
--------------------------- Bottom of data ---------------------------
```


