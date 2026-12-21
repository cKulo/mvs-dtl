DTL      TITLE 'DTL  Display Tape Labels        '                       00010000
*                                                                       00020000
         MACRO                                                          00030000
&LABEL   MWTO  &TEXT                                                    00040000
         AIF   (L'&TEXT LE 70).GOON                                     00050000
         MNOTE 8,'MWTO   Text length exceeds taget size'                00060000
.GOON    ANOP                                                           00070000
&LABEL   LA    1,&TEXT                                                  00080000
         LA    15,L'&TEXT                                               00090000
         BAL   14,MWTO                                                  00100000
         MEND                                                           00110000
*                                                                       00120000
         MACRO                                                          00130000
&LABEL   TEXT  &TEXT                                                    00140000
         LCLA  &L                                                       00150000
&L       SETA  K'&TEXT-2                                                00160000
         AIF   (&L LE 70).GOON                                          00170000
         MNOTE 8,'TEXT   Text length exceeds taget size'                00180000
.GOON    ANOP                                                           00190000
&LABEL   DC    H'&L'                                                    00200000
         DC    C&TEXT                                                   00210000
         MEND                                                           00220000
*                                                                       00230000
         MACRO                                                          00240000
&LABEL   SYSPRINT &ASA=                                                 00250014
         AIF   ('&LABEL' EQ '').MVI                                     00250114
&LABEL   DS    0H                                                       00250214
.MVI     ANOP                                                           00251014
         AIF   ('&ASA' EQ '').BAL                                       00252014
         MVI   IOASA,&ASA                                               00260014
.BAL     ANOP                                                           00261014
         BAL   14,WTO2PRT                                               00270000
         MEND                                                           00280000
*                                                                       00290000
         MACRO                                                          00300000
&LABEL   CLEAR &C                      CLEAR STRING                     00310000
&LABEL   MVI   &C,C' '                                                  00320000
         MVC   &C+1(L'&C-1),&C                                          00330000
         MEND                                                           00340000
*                                                                       00350000
         MACRO                                                          00360000
         INCR  &C                      INCREMENT COUNTER                00370000
         LA    0,1                                                      00380000
         A     0,&C                                                     00390000
         ST    0,&C                                                     00400000
         MEND                                                           00410000
*                                                                       00420000
         MACRO                                                          00430000
         DECR  &C                      DECREMENT COUNTER                00440000
         L     0,&C                                                     00450000
         BCTR  0,0                                                      00460000
         ST    0,&C                                                     00470000
         MEND                                                           00480000
*                                                                       00490000
         MACRO                                                          00500000
&LABEL   NUMS  &T,&S                                                    00510000
         AIF   ('&S'(1,1) EQ '(').NM1                                   00520000
&LABEL   L     0,&S                                                     00530000
         AGO   .NM2                                                     00540000
.NM1     ANOP                                                           00550000
&LABEL   LR    0,&S                                                     00560000
.NM2     ANOP                                                           00570000
         LA    15,&T                                                    00580000
         BAL   14,LNUMS                                                 00590000
         MEND                                                           00600000
*                                                                       00610000
         MACRO                                                          00620000
         IOREQ &CCW,&TM=                                                00630000
         LCLC  &R                                                       00640000
         AIF   ('&TM' NE '').REG1                                       00650000
         LA    14,*+16                                                  00660000
&R       SETC  '14'                                                     00670000
         AGO   .REG2                                                    00680000
.REG1    ANOP                                                           00690000
&R       SETC  '&TM'                                                    00700000
         AIF   ('&TM'(1,1) EQ '(').REG2                                 00710000
&R       SETC  '0'                                                      00720000
         LA    0,&TM                                                    00730000
.*       MVC   TAPE+DCBEODA-IHADCB,=AL3(&TM)    SET EOD ADDRESS         00740000
.*       AGO   .BAL                                                     00750000
.REG2    ANOP                                                           00760000
         STCM  &R,7,TAPE+DCBEODA-IHADCB   SET EOD ADDRESS               00770000
.BAL     ANOP                                                           00780000
         LA    1,&CCW                                                   00790000
         BAL   14,TPREQ                                                 00800000
         MEND                                                           00810000
*                                                                       00820000
         MACRO                                                          00830000
&NAME    HEX   &OUT,&IN                                                 00840000
         LCLC  &IN1                                                     00850000
&IN1     SETC  '&IN'                                                    00860000
         AIF   ('&NAME' EQ '').NONAME                                   00870000
&NAME    DS    0H                                                       00880000
.NONAME  ANOP                                                           00890000
         MVI   $$HEX+15,X'0F'                                           00900000
         AIF   ('&IN'(1,1) NE '(').NOREG1                               00910000
         ST    &IN,$$HEXR                                               00920000
&IN1     SETC  '$$HEXR'                                                 00930000
.NOREG1  ANOP                                                           00940000
         MVO   $$HEX,&IN1                                               00950000
         UNPK  &OUT,$$HEX              CONVERT IN DISPLAYABLE FORM.     00960000
         L     14,=V(HEX)                                               00970000
         TR    &OUT,0(14)                                               00980000
         MEND                                                           00990000
*                                                                       01000000
*                                                                       01010000
DTL      CSECT                                                          01020000
DTL      AMODE 24                                                       01030000
DTL      RMODE 24                                                       01040000
         SAVE  (14,12),,DTL-&SYSDATE-&SYSTIME-----KULOVITS-CHRISTIAN    01050000
         LR    10,15                                                    01060000
         LA    15,2048                                                  01070000
         SLL   15,1                                                     01080000
         LA    11,0(15,10)                                              01090000
         LA    12,0(15,11)                                              01100000
         USING DTL,10,11,12                                             01110000
         LA    15,LSA                                                   01120000
         USING LSA,13                                                   01130000
         ST    15,8(13)                SAVE IN HSA                      01140000
         ST    13,4(15)                SAVE IN LSA                      01150000
         LR    13,15                                                    01160000
*                                                                       01170000
         TESTAUTH FCTN=1                                                01180000
         LTR   15,15                   IS APF ON ?                      01190000
         BZ    EXTRACT                 YES ...                          01200000
         WTO   'DTL    APF authorization required, processing aborted .X01210000
               ..',ROUTCDE=11                                           01220000
         B     RC12                                                     01230000
*                                                                       01240000
EXTRACT  DS    0H                                                       01250000
         EXTRACT EXTANSW,FIELDS=(COMM,TSO)                              01260000
*                                                                       01270000
         L     14,TSO                                                   01280000
         TM    0(14),X'80'             RUNNING UNDER TSO ?              01290000
         BNO   COMCSCB                 NO ...                           01300000
         OI    MYFLAG,TPG              SWITCH TO TPG MODE               01310000
         B     TOPSTACK                                                 01320000
*                                                                       01330000
COMCSCB  DS    0H                                                       01340000
         L     5,COMM                                                   01350000
         USING COMLIST,5                                                01360000
         L     3,COMCIBPT                                               01370000
         USING CIB,3                                                    01380000
*                                                                       01390000
         LTR   3,3                                                      01400000
         BZ    SETCOUNT                                                 01410000
*                                                                       01420000
         LH    15,CIBXOFF              GET OFFSET TO CIB EXTENSION      01430000
         LA    15,0(15,3)                                               01440000
         USING CIBX,15                                                  01450000
         MVC   XCNID,CIBXCNID                                           01460000
         DROP  15                                                       01470000
*                                                                       01480000
         CLI   CIBVERB,CIBSTART                                         01490000
         BNE   DELSCIB                                                  01500000
*                                                                       01510000
*        Scan  execution time options:                                  01520000
*              NOMOUNT .. simulate tape I/O                             01530000
*              NOCONS  .. no WTO to console, use routecode 11           01531017
*              DEBUG ....                                               01540000
*                                                                       01550000
         LH    15,CIBDATLN                                              01560000
         LTR   15,15                                                    01570000
         BZ    DELSCIB                                                  01580000
         LA    0,4+7(,15)                                               01590000
         STH   0,WTOL                                                   01600000
         BCTR  15,0                                                     01610000
         MVC   WTOL+4+7(0),CIBDATA                                      01620000
         EX    15,*-6                                                   01630000
         WTO   MF=(E,WTOL)                                              01640000
*                                                                       01650000
         CLC   =C'NOMOUNT',CIBDATA                                      01660000
         BNE   DELSCIB                                                  01670000
         OI    MYFLAG,NOMOUNT                                           01680000
*                                                                       01690000
DELSCIB  DS    0H                      Delete START CIB                 01700000
         QEDIT ORIGIN=COMCIBPT,BLOCK=(3)                                01710000
         DROP  3                                                        01720000
         LTR   15,15                                                    01730000
         BZ    SETCOUNT                                                 01740000
         HEX   SCIBDEL+36(8),(15)                                       01750000
         WTO   MF=(E,SCIBDEL),ROUTCDE=11                                01760000
*                                                                       01770000
SETCOUNT DS    0H                                                       01780000
         QEDIT ORIGIN=COMCIBPT,CIBCTR=1                                 01790000
*                                                                       01800000
TOPSTACK DS    0H                                                       01810000
         BAL   14,OPNPRT                                                01820000
GETTPE   DS    0H                                                       01830000
         BAL   14,OPNTPE                                                01840000
*                                                                       01850000
WAIT     DS    0H                                                       01860000
         TM    MYFLAG,TPG              running under TSO ?              01870000
         BNO   WAIT010                 no ...                           01880000
         TPUT  PROMPT,L'PROMPT                                          01890000
         TGET  CBUFDAT,L'CBUFDAT                                        01900000
         LTR   1,1                     input available ?                01910000
         BZ    WAIT                    NO ...                           01920000
         LR    15,1                                                     01930000
         LA    1,4(,1)                                                  01940000
         STH   1,CBUFL                 SAVE LENGTH OF RESPONSE          01950000
         XC    CBUFO,CBUFO                                              01960000
         BCTR  15,0                                                     01970000
         L     14,=V(CAPS)                                              01980000
         TR    CBUFDAT(0),0(14)                                         01990000
         EX    15,*-6                                                   02000000
         B     MFY010                                                   02010000
WAIT010  DS    0H                                                       02020000
         WTO   'DTL  Waiting for requests',ROUTCDE=11                   02030000
WAIT020  DS    0H                                                       02040000
         L     1,COMECBPT                                               02050000
         WAIT  ECB=(1)                                                  02060000
         L     3,COMCIBPT                                               02070000
         USING CIB,3                                                    02080000
         LH    15,CIBXOFF              GET OFFSET TO CIB EXTENSION      02090000
         LA    15,0(15,3)                                               02100000
         USING CIBX,15                                                  02110000
         MVC   XCNID,CIBXCNID                                           02120000
         DROP  15                                                       02130000
*                                                                       02140000
MODIFY   CLI   CIBVERB,CIBMODFY                                         02150000
         BNE   STOP                                                     02160000
*                                                                       02170000
*        SOME  COMMAND PROCESSING                                       02180000
*                                                                       02190000
         LH    15,CIBDATLN                                              02200000
         LTR   15,15                                                    02210000
         BZ    DELCIB                                                   02220000
*                                                                       02230000
         LA    1,4(,15)                                                 02240000
         STH   1,CBUFL                 SAVE LENGTH OF RESPONSE          02250000
         XC    CBUFO,CBUFO                                              02260000
         BCTR  15,0                                                     02270000
         MVC   CBUFDAT(0),CIBDATA                                       02280000
         EX    15,*-6                                                   02290000
         L     14,=V(CAPS)                                              02300000
         TR    CBUFDAT(0),0(14)                                         02310000
         EX    15,*-6                                                   02320000
         TM    MYFLAG,TPG              running under TSO ?              02330000
         BO    MFY010                  yes ...                          02340000
*                                                                       02350000
         LA    0,1+4+13(,15)                                            02360000
         STH   0,WTOL                  SET LENGTH FOR WTO               02370000
         MVC   WTOL+4+7(6),=C'F DTL,'  LOG REQUEST TO JOBLOG            02380000
         MVC   WTOL+4+13(0),CBUFDAT                                     02390000
         EX    15,*-6                                                   02400000
         WTO   MF=(E,WTOL)                                              02410000
*                                                                       02420000
MFY010   DS    0H                      LOG REQUEST TO SYSPRINT          02430000
         CLEAR IOAREA                                                   02440000
         BAL   14,PRINT                                                 02450000
         CLEAR IOAREA                                                   02460000
         LH    15,CIBDATLN                                              02470000
         BCTR  15,0                                                     02480000
         MVI   IOASA,ASASK3                                             02490000
         MVC   IODATA+4(3),=C'CMD'                                      02500000
         MVC   IODATA+11(6),=C'F DTL,'                                  02510000
         MVC   IODATA+17(0),CBUFDAT                                     02520000
         EX    15,*-6                                                   02530000
         BAL   14,PRINT                                                 02540000
*                                                                       02550000
DOIT     DS    0H                                                       02560000
         BAL   14,CMDPROC                                               02570000
         TM    MYFLAG,TPG              running under TSO ?              02580000
         BO    WAIT                    yes ...                          02590000
*                                                                       02600000
DELCIB   DS    0H                                                       02610000
         QEDIT ORIGIN=COMCIBPT,BLOCK=(3)     DELETE CIB                 02620000
         LTR   15,15                                                    02630000
         BZ    WAIT                                                     02640000
         HEX   CIBDEL+30(8),(15)                                        02650000
         WTO   MF=(E,CIBDEL),ROUTCDE=11                                 02660000
         B     RC12                                                     02670000
*                                                                       02680000
STOP     CLI   CIBVERB,CIBSTOP                                          02690000
         BE    STOPIT                                                   02700000
         HEX   BADVERB+34(2),CIBVERB                                    02710000
         WTO   MF=(E,BADVERB),ROUTCDE=11                                02720000
         B     STOPCIB                                                  02730000
STOPIT   DS    0H                                                       02740000
         WTO   'DTL    Stop command received',ROUTCDE=11                02750000
*                                                                       02760000
STOPCIB  DS    0H                                                       02770000
         TM    MYFLAG,TPG              running under TSO ?              02780000
         BO    RC00                    yes ...                          02790000
         QEDIT ORIGIN=COMCIBPT,BLOCK=(3)     DELETE CIB                 02800000
*                                                                       02810000
RC00     DS    0H                                                       02820000
         LA    5,0                                                      02830000
         B     RETURN                                                   02840000
RC04     DS    0H                                                       02850000
         LA    5,4                                                      02860000
         B     RETURN                                                   02870000
RC08     DS    0H                                                       02880000
         LA    5,8                                                      02890000
         B     RETURN                                                   02900000
RC12     DS    0H                                                       02910000
         LA    5,12                                                     02920000
         B     RETURN                                                   02930000
RC16     DS    0H                                                       02940000
         LA    5,16                                                     02950000
         B     RETURN                                                   02960000
RC20     DS    0H                                                       02970000
         LA    5,20                                                     02980000
RETURN   DS    0H                                                       02990000
         BAL   14,CLSPRT                                                03000000
         BAL   14,CLSTPE                                                03010000
         LM    2,3,ABUFFER                                              03020000
         LTR   3,3                                                      03030000
         BZ    RET                                                      03040000
         STORAGE RELEASE,LENGTH=(2),ADDR=(3)                            03050000
RET      DS    0H                                                       03060000
         L     13,4(13)                                                 03070000
         LR    15,5                                                     03080000
         RETURN (14,12),T,RC=(15)                                       03090000
         DROP  3                                                        03100000
*                                                                       03110000
*                                                                       03120000
*                                                                       03130000
OPNPRT   DS    0H                                                       03140000
         ST    14,OPRT14                                                03150000
         OPEN  (SYSPRINT,OUTPUT)       OPEN DCB                         03160000
*        TM    SYSPRINT+DCBOFLGS-IHADCB,DCBOFOPN DCB IS OPEN ?          03170000
*        BNO   RC12                    NO ...                           03180000
         L     14,OPRT14                                                03190000
         BR    14                                                       03200000
OPRT14   DS    F                                                        03210000
*                                                                       03220000
CLSPRT   DS    0H                                                       03230000
         ST    14,CPRT14                                                03240000
         TM    SYSPRINT+DCBOFLGS-IHADCB,DCBOFOPN                        03250000
         BNO   CPRTRT                                                   03260000
         CLOSE SYSPRINT                                                 03270000
CPRTRT   DS    0H                                                       03280000
         L     14,CPRT14                                                03290000
         BR    14                                                       03300000
CPRT14   DS    F                                                        03310000
*                                                                       03320000
CLSTPE   DS    0H                                                       03330000
         ST    14,CTPE14                                                03340000
         TM    TAPE+DCBOFLGS-IHADCB,DCBOFOPN                            03350000
         BNO   CTPERT                                                   03360000
         CLOSE (TAPE,REWIND)                                            03370000
CTPERT   DS    0H                                                       03380000
         L     14,CTPE14                                                03390000
         BR    14                                                       03400000
CTPE14   DS    F                                                        03410000
*                                                                       03420000
CMDPROC  DS    0H                                                       03430000
         STM   14,9,CMDSA                                               03440000
         OI    MYFLAG,CMDSCAN                                           03450000
*                                                                       03460000
         LA    15,255                                                   03470000
         SLL   15,24                                                    03480000
         ST    15,ANS                  PRESET ANS WITH X'FF000000'      03490000
*                                                                       03500000
         CALLTSSR EP=IKJSCAN,MF=(E,CSPL)                                03510000
*                                                                       03520000
CMD110   DS    0H                                                       03530000
         TM    CSOAFLG,CSOAQM          QUESTION MARK ?                  03540000
         BO    HELP                                                     03550000
         TM    CSOAFLG,CSOANOC         NO COMMAND ?                     03560000
         BO    CMD999                                                   03570000
         TM    CSOAFLG,CSOABAD         BAD COMMAND ?                    03580000
         BO    CMD890                                                   03590000
         TM    CSOAFLG,CSOAEXEC        IMPLICIT EXEC CMD ?              03600000
         BO    CMD890                                                   03610000
*                                                                       03620000
*        TM    CSOAFLG,CSOAVNP         VALID NO PARAMETERS ?            03630000
*        TM    CSOAFLG,CSOAVWP         VALID WITH PARAMETERS ?          03640000
*                                                                       03650000
CMD120   DS    0H                                                       03660000
         MVI   ECTSCMD,C' '                                             03670000
         MVC   ECTSCMD+1(L'ECTSCMD-1),ECTSCMD                           03680000
         L     15,CSOACNM              A(COMMAND)                       03690000
         LH    1,CSOALNM               L'COMMAND                        03700000
         BCTR  1,0                                                      03710000
         MVC   ECTSCMD(0),0(15)                                         03720000
         EX    1,*-6                                                    03730000
*                                                                       03740000
CMD200   CLC   =C'DISPLAY ',ECTSCMD                                     03750000
         BE    CMD290                                                   03760000
         CLC   =C'DIS ',ECTSCMD                                         03770000
         BE    CMD290                                                   03780000
         CLC   =C'D ',ECTSCMD                                           03790000
         BE    CMD290                                                   03800000
*                                                                       03810000
         CLC   =C'MOUNT ',ECTSCMD                                       03820000
         BNE   CMD210                                                   03830000
         NI    MYFLAG,255-NOMOUNT                                       03840000
         B     GETTPE                                                   03850000
*                                                                       03860000
CMD210   CLC   =C'REWIND ',ECTSCMD                                      03870000
         BE    BSCREW                                                   03880000
         CLC   =C'REW ',ECTSCMD                                         03890000
         BE    BSCREW                                                   03900000
*                                                                       03910000
         CLC   =C'UNLOAD ',ECTSCMD                                      03920000
         BE    BSCUNL                                                   03930000
         CLC   =C'UNL ',ECTSCMD                                         03940000
         BE    BSCUNL                                                   03950000
         CLC   =C'U ',ECTSCMD                                           03960000
         BE    BSCUNL                                                   03970000
*                                                                       03980000
         CLC   =C'ANALYSE',ECTSCMD                                      03981005
         BE    ANALYSE                                                  03982005
*                                                                       03987005
CMD230   CLC   =C'READ ',ECTSCMD                                        03990000
         BE    CMD230A                                                  04000000
         CLC   =C'R ',ECTSCMD                                           04010000
         BNE   CMD240                                                   04020000
CMD230A  DS    0H                                                       04030000
         L     0,=V(PCLREAD)                                            04040000
         ST    0,PPLPCL                                                 04050000
         BAL   14,CMD900                                                04060000
         L     9,ANS                                                    04070000
         USING PDLREAD,9                                                04080000
         L     1,RSKV                                                   04090000
         MVC   RQSKIP,0(1)                                              04100000
         L     1,RCTV                                                   04110000
         MVC   RQCOUNT,0(1)                                             04120000
         B     BSCREAD                                                  04130000
         DROP  9                                                        04140000
*                                                                       04150000
CMD240   CLC   =C'REREAD ',ECTSCMD                                      04160000
         BE    BSCRREAD                                                 04170000
         CLC   =C'RREAD',ECTSCMD                                        04180000
         BE    BSCRREAD                                                 04190000
         CLC   =C'RR',ECTSCMD                                           04200000
         BE    BSCRREAD                                                 04210000
*                                                                       04220000
CMD250   L     0,=V(PCLCNT)                                             04230000
         ST    0,PPLPCL                                                 04240000
         BAL   14,CMD900                                                04250000
         L     9,ANS                                                    04260000
         USING PDLCNT,9                                                 04270000
         L     1,CNTV                                                   04280000
         MVC   RQCOUNT,0(1)                                             04290000
         DROP  9                                                        04300000
*                                                                       04310000
         CLC   =C'FSPB ',ECTSCMD                                        04320000
         BNE   CMD260                                                   04330000
         B     BSCFSPB                                                  04340000
*                                                                       04350000
CMD260   CLC   =C'BSPB',ECTSCMD                                         04360000
         BNE   CMD270                                                   04370000
         B     BSCBSPB                                                  04380000
*                                                                       04390000
CMD270   CLC   =C'FSPF',ECTSCMD                                         04400000
         BNE   CMD280                                                   04410000
         B     BSCFSPF                                                  04420000
*                                                                       04430000
CMD280   CLC   =C'BSPF',ECTSCMD                                         04440000
         BNE   CMD300                                                   04450000
         B     BSCBSPF                                                  04460000
*                                                                       04470000
CMD290   L     0,=V(PCLDISP)                                            04480000
         ST    0,PPLPCL                                                 04490000
         BAL   14,CMD900                                                04500000
         L     9,ANS                                                    04510000
         USING PDLDISP,9                                                04520000
         CLC   REQUEST,=H'1'           DISPLAY VOLUME ?                 04530000
         BE    DVOLUME                 YES ...                          04540000
         CLC   REQUEST,=H'2'           DISPLAY LABEL ?                  04550000
         BE    CMD292A                 YES ...                          04560000
*                                                                       04570000
CMD292A  DS    0H                                                       04580000
         L     1,LABV                                                   04590000
         L     14,0(,1)                                                 04600000
         L     1,LABV+8                                                 04610000
         LTR   1,1                                                      04620000
         BNZ   CMD292B                                                  04630000
         LA    15,0                                                     04640000
         BCTR  15,0                                                     04650000
         LPR   15,15                                                    04660000
         B     CMD292C                                                  04670000
CMD292B  L     15,0(,1)                                                 04680000
CMD292C  MH    14,=H'3'                CONVERT TO NL                    04690000
         SH    14,=H'2'                                                 04700000
         MH    15,=H'3'                CONVERT TO NL                    04710000
         STM   14,15,CDLRNG1                                            04720000
*                                                                       04730000
         NI    CDLFLG1,255-CDL1DTL-CDL1SUM                              04740000
         CLC   DTLKWD,=H'1'                                             04750000
         BNE   CMD292D                                                  04760000
         OI    CDLFLG1,CDL1DTL                                          04770000
CMD292D  CLC   SUMKWD,=H'1'                                             04780000
         BNE   CMD292Z                                                  04790000
         OI    CDLFLG1,CDL1SUM                                          04800000
CMD292Z  DS    0H                                                       04810000
         B     DLABEL                                                   04820000
         DROP  9                                                        04830000
*                                                                       04840000
CMD300   CLC   =C'END ',ECTSCMD                                         04850000
         BE    STOPCIB                                                  04860000
         CLC   =C'STOP ',ECTSCMD                                        04870000
         BE    STOPCIB                                                  04880000
         CLC   =C'QUIT ',ECTSCMD                                        04890000
         BE    STOPCIB                                                  04900000
*                                                                       04910000
         B     CMD880                                                   04920000
*                                                                       04930000
CMD880   DS    0H                                                       04940000
         MWTO  BLANK                                                    04950000
         BAL   14,WTOTYPD                                               04960000
         MWTO  CMDNTF                                                   04970000
         BAL   14,WTOTYPD                                               04980000
         SYSPRINT ASA=ASASK2                                            04990000
         B     CMD999                                                   05000000
CMDNTF   DC    C'       Command not found'                              05010000
*                                                                       05020000
CMD890   DS    0H                                                       05030000
         MWTO  BLANK                                                    05040000
         BAL   14,WTOTYPD                                               05050000
         MWTO  SCNERR                                                   05060000
         BAL   14,WTOTYPD                                               05070000
         SYSPRINT ASA=ASASK2                                            05080000
         B     CMD999                                                   05090000
SCNERR   DC    C'       Invalid command name syntax'                    05100000
*                                                                       05110000
CMD900   DS    0H                                                       05120000
         ST    14,CMD900SA                                              05130000
*                                                                       05140000
PARSIT   CALLTSSR EP=IKJPARS,MF=(E,PPL)                                 05150000
         L     14,CMD900SA                                              05160000
         LTR   15,15                                                    05170000
         BZR   14                                                       05180000
CMD990   DS    0H                                                       05190000
         MWTO  BLANK                                                    05200000
         BAL   14,WTOTYPD                                               05210000
         MWTO  PRSERR                                                   05220000
         BAL   14,WTOTYPD                                               05230000
         SYSPRINT ASA=ASASK2                                            05240000
         B     CMD999                                                   05250000
CMD900SA DS    F                                                        05260000
PRSERR   DC    C'       Syntax error in command input'                  05270000
*                                                                       05280000
CMD999   DS    0H                                                       05290000
         IKJRLSA ANS                                                    05300000
         NI    MYFLAG,255-CMDSCAN                                       05310000
         LM    14,9,CMDSA                                               05320000
         BR    14                                                       05330000
CMDSA    DS    12F                                                      05340000
*                                                                       05350000
*                                                                       05360000
*                                                                       05370000
OPNTPE   DS    0H                                                       05380000
         TM    MYFLAG,NOMOUNT                                           05390000
         BOR   14                                                       05400000
         ST    14,OTPE14                                                05410000
*                                                                       05420000
         DEVTYPE TAPE+DCBDDNAM-IHADCB,TDEVTYPE                          05430000
         CLI   DEVCLASS,X'80'          TAPE DEVICE ?                    05440000
         BE    OTPE010R                YES ...                          05450000
         WTO   'DTL    Invalid device class',ROUTCDE=11                 05460000
         B     RC12                    AND RETURN                       05470000
*                                                                       05480000
OTPE010R DS    0H                                                       05490000
         RDJFCB TAPE                                                    05500000
         L     1,=V(JFCBA)                                              05510000
         USING INFMJFCB,1                                               05520000
         TM    JFCBLTYP,JFCBLP         BLP IS SPECIFIED ?               05530000
         BO    OTPE010B                                                 05540000
         TESTAUTH FCTN=1                                                05550000
         LTR   15,15                   IS APF ON ?                      05560000
         BZ    OTPE010A                YES ...                          05570000
         WTO   'DTL  Specification of LABEL=(..,BLP) for file IEFRDER rX05580000
               equired!',ROUTCDE=11                                     05590000
         B     RC12                                                     05600000
OTPE010A DS    0H                                                       05610000
         OI    JFCBLTYP,JFCBLP         APF REQUIRED                     05620000
OTPE010B DS    0H                                                       05630000
         MVC   JFCBFLSQ,=H'0'          SET FILE SEQUENCE NUMBER         05640000
         MVC   VOLSER,JFCBVOLS         SAVE VOLSER FROM JCL             05650000
         DROP  1                                                        05660000
*                                                                       05670000
         OPEN  (TAPE,INPUT),TYPE=J                                      05680000
         TM    TAPE+DCBOFLGS-IHADCB,DCBOFOPN                            05690000
         BO    OTPE010                                                  05700000
         WTO   'DTL  Open failed for file IEFRDER',ROUTCDE=11           05710000
         B     RC12                                                     05720000
*                                                                       05730000
OTPE010  DS    0H                                                       05740000
         L     15,TAPE+DCBDEBAD-IHADCB A(DEB)                           05750000
         L     15,DEBSUCBA-DEBBASIC(,15)  A(UCB)                        05760000
         MVC   UNIT,UCBNAME-UCBOB(15)  INSERT UCBNAME                   05770000
*                                                                       05780000
OTPE020  DS    0H                                                       05790000
         XC    ABUFFER,ABUFFER                                          05800000
         L     2,TBLKSIZ               GET MAXIMAL BLKSIZE              05810000
         ST    2,ABUFFER                                                05820000
         STORAGE OBTAIN,LENGTH=(2),ADDR=ABUFFER+4,LOC=BELOW             05830000
         L     8,ABUFFER+4                                              05840000
         USING BUFFER,8                                                 05850000
*                                                                       05860000
         BAL   14,GETVOL               GET VOLUME INFORMATION           05870000
*                                                                       05880000
OTPE090  DS    0H                                                       05890000
         L     14,OTPE14                                                05900000
         BR    14                                                       05910000
OTPE14   DS    F                                                        05920000
*                                                                       05930000
*                                                                       05940000
         SPACE 5                                                        05950000
*                                                                       05960000
* Convert binary number to left adjusted character                      05970000
*                                                                       05980000
*              on entry:                                                05990000
*                 r0  = binary number to convert                        06000000
*                 r14 = return address                                  06010000
*                 r15 = address of target area                          06020000
*              on exit:                                                 06030000
*                                                                       06040000
LNUMS    DS    0H                                                       06050000
         STM   14,2,LNUSA                                               06060000
         CVD   0,D                                                      06070000
         MVC   ZONED,PAT16                                              06080000
         LA    1,ZONED+L'ZONED-1                                        06090000
         EDMK  ZONED,D                                                  06100000
         BNM   LNU010                                                   06110000
         BCTR  1,0                                                      06120000
LNU010   DS    0H                                                       06130000
         LA    2,ZONED+L'ZONED                                          06140000
         SR    2,1                                                      06150000
         BCTR  2,0                                                      06160000
         MVC   0(0,15),0(1)                                             06170000
         EX    2,*-6                                                    06180000
         LM    14,2,LNUSA                                               06190000
         BR    14                                                       06200000
LNUSA    DS    5F                                                       06210000
ZONED    DS    CL16                                                     06220000
PAT16    DC    X'60202020202020202020202020202120'                      06230000
         SPACE 5                                                        06240000
*                                                                       06250000
* Convert Data Set Sequence Number to Standard Label Number             06260000
*                                                                       06270000
*              on entry:                                                06280000
*                 r1  = label number                                    06290000
*                 r14 = return address                                  06300000
*              on exit:                                                 06310000
*                 r0  = standard label number                           06320000
*                 r1  = 'HDR ' / 'DATA' / 'EOF '                        06330000
*                                                                       06340000
NL2SL    DS    0H                                                       06350000
         STM   14,15,NL2SLSA                                            06360000
         LR    15,1                                                     06370000
         SR    14,14                                                    06380000
         LA    1,3                                                      06390000
         LA    15,2(,15)                                                06400000
         DR    14,1                    (nl+2)/3                         06410000
         LR    0,15                    load sl label number             06420000
         SLL   14,2                                                     06430000
         LA    1,NL2SLTYP                                               06440000
         L     1,0(14,1)               load label type                  06450000
         LM    14,15,NL2SLSA                                            06460000
         BR    14                                                       06470000
NL2SLSA  DS    2F                                                       06480000
NL2SLTYP DC    C'HDR ',C'DATA',C'EOF '                                  06490000
*                                                                       06500000
         SPACE 5                                                        06510000
*                                                                       06520000
* Position tape to a specific label number                              06530000
*                                                                       06540000
*              on entry:                                                06550000
*                 r1  = label number                                    06560000
*                 r14 = return address                                  06570000
*              on exit:                                                 06580000
*                                                                       06590000
REPOS    DS    0H                                                       06600000
         STM   14,2,REPSA                                               06610000
         LM    14,15,REPSA                                              06620000
         BR    14                                                       06630000
REPSA    DS    5F                                                       06640000
         SPACE 3                                                        06650000
*                                                                       06660000
*                                                                       06670000
*                                                                       06680000
HELP     DS    0H                                                       06690000
         TM    MYFLAG,TPG              running under TSO ?              06700000
         BO    CMD999                  yes ...                          06710000
         BAL   14,SETIME                                                06720000
         SR    0,0                                                      06730000
         WTO   TEXT=((WTYPCCL,C),                                      X06740000
               (WTYPCLL,L),                                            X06750000
               (H01,L),(H02,D),(H03,D),(H04,D),(H05,D),                X06760000
               (H06,D),(H07,D),(H08,D),(H09,D),(H10,D),                X06770000
               (H11,D),(H12,D),(H13,D),(H14,D),(H15,D),                X06780000
               (H16,D),(H17,D),(H18,D),(H19,D),(H20,D),                X06790000
               (H21,D),(H22,D),(H23,D),                                X06800018
               (BOTTOM,DE)),                                           X06810000
               CONSID=XCNID,                                           X06820000
               AREAID=A,                                               X06830000
               DESC=(8,9),                                             X06840000
               MCSFLAG=(NOCPY,RESP)                                     06850000
         B     CMD999                                                   06860000
*                                                                       06870000
*                                                                       06880000
BSCUNL   DS    0H                                                       06890000
         IOREQ CCWUNL                  REWIND UNLOAD TAPE               06900000
         LTR   15,15                                                    06901014
         BNZ   CMD999                                                   06902014
         MWTO  UNLMSG1                                                  06910000
         MVC   WTYPD+2+33(6),VOLSER                                     06920000
         MVC   WTYPD+2+48(3),UNIT                                       06930000
         BAL   14,WTOTYPD                                               06940000
         SYSPRINT ASA=ASASK3                                            06950000
         BAL   14,GETVOL               VOLUME MAY BE CHANGED            06960000
         B     CMD999                                                   06970000
*                                                                       06980000
BSCREW   DS    0H                                                       06990000
         BAL   14,LPOINT               REWIND TAPE                      07000000
         MWTO  RWDMSG                                                   07010000
         MVC   WTYPD+2+33(6),VOLSER                                     07020000
         MVC   WTYPD+2+48(3),UNIT                                       07030000
         BAL   14,WTOTYPD                                               07040000
         SYSPRINT ASA=ASASK2                                            07050000
         B     TAPEPOS                                                  07060000
*                                                                       07070000
BSCBSPF  DS    0H                                                       07080000
         XC    CNTBLK,CNTBLK                                            07081020
         L     3,RQCOUNT                                                07090000
BSPF000  DS    0H                                                       07100000
         LA    0,1                                                      07110000
         C     0,CNTNL                 CURRENT LABEL = 1 ?              07120000
         BL    BSPF010                 NO ...                           07130000
         BAL   14,LPOINT                                                07140000
         B     BSPF010A                                                 07150000
BSPF010  DS    0H                                                       07160000
         IOREQ CCWBSPF                 BACKSPACE FILE                   07170000
         LTR   15,15                                                    07171014
         BNZ   CMD999                                                   07172014
         NI    DTLFLG2,255-DTL2ATM     RESET FLAG                       07180000
         OI    DTLFLG2,DTL2BTM         SET FLAG                         07190000
         DECR  CNTNL                                                    07200000
         BCT   3,BSPF000                                                07210000
BSPF010A DS    0H                                                       07220000
         MWTO  BSPFMSG                                                  07230000
         BAL   14,WTOTYPD                                               07240000
         SYSPRINT ASA=ASASK2                                            07250000
         B     TAPEPOS                                                  07260000
*                                                                       07270000
BSCFSPF  DS    0H                                                       07280000
         L     3,RQCOUNT                                                07290000
FSPF000  DS    0H                                                       07300000
         L     0,CNTBLK                ANY BLOCKS READ FROM             07310000
         XC    CNTBLK,CNTBLK                                            07311020
         LTR   0,0                        CURRENT LABEL ?               07320000
         BNZ   FSPF020                 YES ...                          07330000
         L     1,ABUFFER+4                                              07340000
         STCM  1,7,CCWREAD+1           SET BUFFER ADDRESS               07350000
         LA    0,80                                                     07360000
         STH   0,CCWREAD+8+6           SET BYTE COUNT                   07370000
         IOREQ CCWREAD,TM=FSPF010T                                      07380000
         LTR   15,15                                                    07381014
         BNZ   CMD999                                                   07382014
         TM    DTLFLG1,DTL1SL          DATA BLOCK READ ON NON SL TAPE ? 07390000
         BNO   FSPF020                 YES ...                          07400000
         CLC   SLLID,=C'EOV'           EOV LABEL ON SL TAPE ?           07410000
         BNE   FSPF020                 NO ...                           07420000
FSPF010T DS    0H                      IF A TM IS SENSED DURING READ    07430000
         MWTO  BLANK                      THERE IS NO DATA BLOCK        07440000
         BAL   14,WTOTYPD                 BETWEEEN 2 TM'S; IT IS        07450000
         MWTO  WLEOV                      THEN ASSUMED THAT THE LOGICAL 07460000
         BAL   14,WTOTYPD                 END OF THE TAPE IS REACHED    07470000
         SYSPRINT ASA=ASASK2                                            07480000
         BAL   14,WTOTYPE                                               07490000
         B     CMD999                                                   07500000
FSPF020  DS    0H                                                       07510000
         IOREQ CCWFSPF                 FOREWARD SPACE FILE              07520000
         LTR   15,15                                                    07521014
         BNZ   CMD999                                                   07522014
         INCR  CNTNL                                                    07540000
         BCT   3,FSPF000                                                07550000
         MWTO  FSPFMSG                                                  07560000
         BAL   14,WTOTYPD                                               07570000
         SYSPRINT ASA=ASASK2                                            07580000
         B     TAPEPOS                                                  07590000
*                                                                       07600000
BSCBSPB  DS    0H                                                       07610000
         L     3,RQCOUNT                                                07620000
BSPB000  DS    0H                                                       07630000
         IOREQ CCWBSPB,TM=BSPB020      BACKSPACE BLOCK                  07640000
         LTR   15,15                                                    07641014
         BNZ   CMD999                                                   07642014
         NI    DTLFLG2,255-DTL2BTM     RESET FLAG                       07650000
         DECR  CNTBLK                                                   07660000
         BCT   3,BSPB000                                                07670000
         MWTO  BSPBMSG                                                  07680000
BSPB010  DS    0H                                                       07690000
         BAL   14,WTOTYPD                                               07700000
         SYSPRINT ASA=ASASK2                                            07710000
         B     TAPEPOS                                                  07720000
BSPB020  DS    0H                                                       07730000
         NI    DTLFLG2,255-DTL2ATM     RESET FLAG                       07740000
         OI    DTLFLG2,DTL2BTM         SET FLAG                         07750000
         XC    CNTBLK,CNTBLK                                            07760000
         DECR  CNTNL                                                    07770000
         MWTO  BSPBTM                                                   07780000
         B     BSPB010                                                  07790000
*                                                                       07800000
BSCFSPB  DS    0H                                                       07810000
         L     3,RQCOUNT                                                07820000
FSPB000  DS    0H                                                       07830000
         IOREQ CCWFSPB,TM=FSPB020      FOREWARD SPACE BLOCK             07840000
         LTR   15,15                                                    07841014
         BNZ   CMD999                                                   07842014
         NI    DTLFLG2,255-DTL2ATM     RESET FLAG                       07850000
         INCR  CNTBLK                                                   07860000
         BCT   3,FSPB000                                                07870000
         MWTO  FSPBMSG                                                  07880000
FSPB010  DS    0H                                                       07890000
         BAL   14,WTOTYPD                                               07900000
         SYSPRINT ASA=ASASK2                                            07910000
         B     TAPEPOS                                                  07920000
FSPB020  DS    0H                                                       07930000
         NI    DTLFLG2,255-DTL2BTM     RESET FLAG                       07940000
         OI    DTLFLG2,DTL2ATM         SET FLAG                         07950000
         XC    CNTBLK,CNTBLK                                            07960000
         INCR  CNTNL                                                    07970000
         MWTO  FSPBTM                                                   07980000
         B     FSPB010                                                  07990000
*                                                                       08000000
TAPEPOS  DS    0H                                                       08010000
         MWTO  TPP1                                                     08020000
         MVC   WTYPD+2+12(6),VOLSER                                     08030000
         BAL   14,WTOTYPD                                               08040000
         SYSPRINT                                                       08050000
*                                                                       08060000
         TM    DTLFLG1,DTL1NL                                           08070000
         BNO   TAP010                                                   08080000
         MWTO  TPP2NL                                                   08090000
         NUMS  WTYPD+2+26,CNTNL                                         08100000
         B     TAP020                                                   08110000
*                                                                       08120000
TAP010   DS    0H                                                       08130000
         MWTO  TPP2SL                                                   08140000
         L     1,CNTNL                                                  08150000
         BAL   14,NL2SL                                                 08160000
         STCM  1,B'1111',WTYPD+2+21                                     08170000
         NUMS  WTYPD+2+14,(0)                                           08180000
*                                                                       08190000
TAP020   DS    0H                                                       08200000
         NUMS  WTYPD+2+40,CNTBLK                                        08210000
         BAL   14,WTOTYPD                                               08220000
         SYSPRINT                                                       08230000
         BAL   14,WTOTYPE                                               08240000
         B     CMD999                                                   08250000
*                                                                       08260000
*                                                                       08270000
BSCRREAD DS    0H                                                       08280000
         LM    0,1,ABUFFER                                              08290000
         STCM  1,7,CCWRREAD+8+1        SET BUFFER ADDRESS               08300000
         STH   0,CCWRREAD+8+6          SET BYTE COUNT                   08310000
         IOREQ CCWRREAD,TM=RREATM      READ NEXT BLOCK                  08320000
         LTR   15,15                                                    08321014
         BNZ   CMD999                                                   08322014
*                                                                       08330000
         MWTO  REAINFO                                                  08360000
         NUMS  WTYPD+2+14,CNTBLK                                        08370000
         L     0,ABUFFER               BUFFER LENGTH                    08380000
         SH    0,IOBCSW+5              - RESIDUAL BYTE COUNT            08390000
         NUMS  WTYPD+2+35,(0)                                           08400000
         HEX   WTYPD+2+43(8),BLKID(4)                                   08410000
         HEX   WTYPD+2+52(8),BLKID+4(4)                                 08420000
         BAL   14,WTOTYPD                                               08430000
         SYSPRINT ASA=ASASK2                                            08440000
*                                                                       08450000
         LA    1,BUFFER                                                 08460000
         BAL   14,WTODUMPT                                              08470000
         BAL   14,WTOTYPE                                               08480000
*                                                                       08490000
         LA    1,BUFFER                                                 08500000
         BAL   14,PDUMPT                                                08510000
         B     CMD999                                                   08520000
RREATM   DS    0H                                                       08530000
         MWTO  REATMDT                                                  08540000
         NUMS  WTYPD+2+36,CNTBLK                                        08550000
         HEX   WTYPD+2+43(8),BLKID(4)                                   08560005
         HEX   WTYPD+2+52(8),BLKID+4(4)                                 08570005
         BAL   14,WTOTYPD                                               08580000
         BAL   14,WTOTYPE                                               08590000
         SYSPRINT ASA=ASASK2                                            08600000
         B     CMD999                                                   08610000
*                                                                       08620000
BSCREAD  DS    0H                                                       08630000
         L     3,RQSKIP                                                 08640000
         LA    3,1(,3)                                                  08650000
         L     4,RQCOUNT                                                08660000
REA000   DS    0H                                                       08670000
         IOREQ CCWRBID                 READ BLOCK ID                    08671014
         LTR   15,15                                                    08672014
         BNZ   CMD999                                                   08673014
         LM    0,1,ABUFFER                                              08680000
         STCM  1,7,CCWREAD+1           SET BUFFER ADDRESS               08690000
         STH   0,CCWREAD+6             SET BYTE COUNT                   08700000
         IOREQ CCWREAD,TM=REATM        READ NEXT BLOCK                  08710000
         LTR   15,15                                                    08711014
         BNZ   CMD999                                                   08712014
*                                                                       08720000
         INCR  CNTBLK                  INCREASE BLOCK COUNTER           08750000
*                                                                       08760000
         BCT   3,REA000                                                 08770000
*                                                                       08780000
REA010   DS    0H                                                       08790000
         MWTO  REAINFO                                                  08800000
         NUMS  WTYPD+2+14,CNTBLK                                        08810000
         HEX   WTYPD+2+43(8),BLKID(4)                                   08811014
         HEX   WTYPD+2+52(8),BLKID+4(4)                                 08812014
         L     0,ABUFFER               BUFFER LENGTH                    08820000
         SH    0,IOBCSW+5              - RESIDUAL BYTE COUNT            08830000
         NUMS  WTYPD+2+35,(0)                                           08840000
         LA    0,1                                                      08850000
         CR    0,4                                                      08860000
         BL    REA010A                                                  08870000
         BAL   14,WTOTYPD                                               08880000
REA010A  SYSPRINT ASA=ASASK2                                            08890000
*                                                                       08900000
         LA    0,1                                                      08910000
         CR    0,4                                                      08920000
         BL    REA010B                                                  08930000
         LA    1,BUFFER                                                 08940000
         BAL   14,WTODUMPT                                              08950000
         BAL   14,WTOTYPE                                               08960000
*                                                                       08970000
REA010B  LA    1,BUFFER                                                 08980000
         BAL   14,PDUMPT                                                08990000
         LA    3,1                                                      09000000
         BCT   4,REA000                                                 09010000
         B     CMD999                                                   09020000
*                                                                       09030000
REATM    DS    0H                                                       09040000
         NI    DTLFLG2,255-DTL2BTM     RESET FLAG                       09050000
         OI    DTLFLG2,DTL2ATM         SET FLAG                         09060000
         MWTO  REATMDT                                                  09070000
         NUMS  WTYPD+2+36,CNTBLK                                        09080000
         BAL   14,WTOTYPD                                               09090000
         BAL   14,WTOTYPE                                               09100000
         SYSPRINT ASA=ASASK2                                            09110000
         XC    CNTBLK,CNTBLK                                            09120000
         INCR  CNTNL                                                    09130000
         B     CMD999                                                   09140000
*                                                                       09150000
*                                                                       09160000
*                                                                       09170000
*                                                                       09180000
GETVOL   DS    0H                                                       09190000
         ST    14,GETV14                                                09200000
*                                                                       09210000
         NI    DTLFLG1,0               RESET LABEL FLAGS                09220000
         LA    0,1                                                      09230000
         ST    0,CNTNL                 RESET CURRENT LABEL COUNTER      09240000
*                                                                       09250000
         LM    0,1,ABUFFER                                              09260000
         STCM  1,7,CCWREAD+1           SET BUFFER ADDRESS               09270000
         STH   0,CCWREAD+6             SET BYTE COUNT                   09280000
         IOREQ CCWREAD,TM=VNLTM        READ VOL1 LABEL                  09290000
         LTR   15,15                                                    09291014
         BNZ   GETV090                                                  09293019
*                                                                       09300000
         USING LABEL,8                                                  09310000
         CLC   SLID,=C'VOL1'           VOL1 HDR FOUND ?                 09320000
         BNE   VNL000                  NO ...                           09330000
         CLI   AV1LSL,C' '             STANDARD LABEL ?                 09340000
         BNE   VAL000                  NO ...                           09350000
*                                                                       09360000
VSL000   DS    0H                                                       09370000
         OI    DTLFLG1,DTL1SL                                           09380000
         MVC   VOLSER,V1SER                                             09390000
*                                                                       09400000
         MWTO  WSLTAPE                                                  09410000
         MVC   WTYPD+2+43(3),UNIT                                       09420000
         BAL   14,WTOTYPD                                               09430000
         SYSPRINT ASA=ASASK3                                            09440000
*                                                                       09450000
         MWTO  WVOL101                                                  09460000
         MVC   WTYPD+2+29(6),V1SER                                      09470000
         BAL   14,WTOTYPD                                               09480000
         SYSPRINT ASA=ASASK2                                            09490000
*                                                                       09500000
         MWTO  WVOL102                                                  09510000
         MVC   WTYPD+2+36(10),V1OWN                                     09520000
         BAL   14,WTOTYPD                                               09530000
         SYSPRINT                                                       09540000
*                                                                       09550000
         MWTO  WSKIP                                                    09560000
         BAL   14,WTOTYPD                                               09570000
         LA    1,BUFFER                                                 09580000
         BAL   14,WTODUMPT                                              09590000
         BAL   14,WTOTYPE                                               09600000
*                                                                       09610000
         LA    1,BUFFER                                                 09620000
         BAL   14,PDUMPT                                                09630000
*                                                                       09640000
         B     GETV090                                                  09650000
*                                                                       09660000
*                                                                       09670000
*                                                                       09680000
VNLTM    DS    0H                                                       09690000
         OI    DTLFLG1,DTL1LTM                                          09700000
         NI    DTLFLG2,255-DTL2TM      RESET FLAG                       09710000
         LM    0,1,ABUFFER                                              09720000
         STCM  1,7,CCWREAD+1           SET BUFFER ADDRESS               09730000
         STH   0,CCWREAD+6             SET BYTE COUNT                   09740000
         IOREQ CCWREAD,TM=VNLTM2       READ BLOCK AFTER LEADING TM      09750000
         LTR   15,15                                                    09751014
         BNZ   CMD999                                                   09752014
         B     VNL000                                                   09760000
VNLTM2   DS    0H                                                       09770000
         OI    DTLFLG2,DTL2EOV         TWO LEADING TM ===> EOV          09780000
*                                                                       09790000
*                                                                       09800000
VNL000   DS    0H                                                       09810000
         OI    DTLFLG1,DTL1NL                                           09820000
*                                                                       09830000
         MWTO  WNLTAPE                                                  09840000
         MVC   WTYPD+2+38(3),UNIT                                       09850000
         BAL   14,WTOTYPD                                               09860000
         SYSPRINT ASA=ASASK3                                            09861021
*                                                                       09861221
         MWTO  REAINFO                                                  09862021
         NUMS  WTYPD+2+14,CNTBLK                                        09863021
         L     0,ABUFFER               BUFFER LENGTH                    09864021
         SH    0,IOBCSW+5              - RESIDUAL BYTE COUNT            09865021
         NUMS  WTYPD+2+35,(0)                                           09866021
         HEX   WTYPD+2+43(8),BLKID(4)                                   09867021
         HEX   WTYPD+2+52(8),BLKID+4(4)                                 09868021
         BAL   14,WTOTYPD                                               09869021
         SYSPRINT ASA=ASASK2                                            09869121
*                                                                       09869221
         MWTO  WSKIP                                                    09869321
         BAL   14,WTOTYPD                                               09869421
*                                                                       09869521
         TM    DTLFLG1,DTL1LTM         LEADING TAPEMARK ?               09869621
         BNO   VNL020                  NO ...                           09869721
         MWTO  WNLLTMK                                                  09869821
         BAL   14,WTOTYPE                                               09869921
         SYSPRINT ASA=ASASK2                                            09870021
*                                                                       09870121
VNL020   DS    0H                                                       09870221
         LA    1,BUFFER                                                 09870321
         BAL   14,WTODUMPT                                              09870421
         BAL   14,WTOTYPE                                               09870521
*                                                                       09870621
         LA    1,BUFFER                                                 09870721
         BAL   14,PDUMPT                                                09870821
         B     GETV090                                                  10100000
*                                                                       10110000
*                                                                       10120000
VAL000   DS    0H                      ISO/ANSI/FIPS LABELS             10130000
         OI    DTLFLG1,DTL1AL                                           10140000
         MVC   VOLSER,AV1SER                                            10150000
*                                                                       10160000
         MWTO  WALTAPE                                                  10170000
         MVC   WTYPD+2+43(3),UNIT                                       10180000
         BAL   14,WTOTYPD                                               10190000
         SYSPRINT ASA=ASASK3                                            10200000
*                                                                       10210000
         MWTO  WVOL101                                                  10220000
         MVC   WTYPD+2+29(6),AV1SER                                     10230000
         BAL   14,WTOTYPD                                               10240000
         SYSPRINT ASA=ASASK2                                            10250000
*                                                                       10260000
         MWTO  WVOL102                                                  10270000
         MVC   WTYPD+2+36(14),AV1OWN                                    10280000
         BAL   14,WTOTYPD                                               10290000
         SYSPRINT                                                       10300000
*                                                                       10310000
         MWTO  WSKIP                                                    10320000
         BAL   14,WTOTYPD                                               10330000
         LA    1,BUFFER                                                 10340000
         BAL   14,WTODUMPT                                              10350000
         BAL   14,WTOTYPE                                               10360000
*                                                                       10370000
         LA    1,BUFFER                                                 10380000
         BAL   14,PDUMPT                                                10390000
         B     GETV090                                                  10400000
*                                                                       10410000
*                                                                       10420000
GETV090  DS    0H                                                       10430000
         L     14,GETV14                                                10440000
         BR    14                                                       10450000
GETV14   DS    F                                                        10460000
*                                                                       10470000
*                                                                       10480000
BADNL    DS    0H                      INVALID COMMAND FOR NL TAPES     10490000
         MWTO  BADREQ                                                   10500000
         BAL   14,WTOTYPD                                               10510000
         MWTO  WBADNL                                                   10520000
         BAL   14,WTOTYPD              ISSUE ERROR MESSAGE              10530000
         BAL   14,WTOTYPE                                               10540000
         B     CMD999                                                   10550000
*                                                                       10560000
LPOINT   DS    0H                                                       10570000
         ST    14,LPTSA                                                 10580000
         IOREQ CCWSNS                  ISSUE SENSE COMMAND              10590000
         LTR   15,15                                                    10591014
         BNZ   CMD999                                                   10592014
         TM    SENSE+1,X'08'           TAPE AT BEGIN-OF-TAPE POSITION ? 10600000
         BO    LPT010                  YES ...                          10610000
         IOREQ CCWRWD                  REWIND TAPE                      10620000
         LTR   15,15                                                    10621014
         BNZ   CMD999                                                   10622014
*                                                                       10630000
*  reset all counters                                                   10640000
         LA    0,0                                                      10650000
         ST    0,CNTBLK                                                 10660000
         ST    0,HDR1CT                                                 10670000
         ST    0,HDR2CT                                                 10680000
         ST    0,UHLXCT                                                 10690000
         ST    0,EOF1CT                                                 10700000
         ST    0,EOF2CT                                                 10710000
         ST    0,EOV1CT                                                 10720000
         ST    0,EOV2CT                                                 10730000
         ST    0,UTLXCT                                                 10740000
*                                                                       10750000
         LA    0,1                                                      10760000
         ST    0,CNTNL                                                  10770000
*                                                                       10780000
         TM    DTLFLG1,DTL1LTM         LEADING TAPEMARK ?               10790000
         BNO   LPT010                                                   10800000
         NI    DTLFLG2,255-DTL2BTM     RESET FLAG                       10810000
         OI    DTLFLG2,DTL2ATM         SET FLAG                         10820000
LPT010   DS    0H                                                       10830000
         L     14,LPTSA                                                 10840000
         BR    14                                                       10850000
LPTSA    DS    F                                                        10860000
*                                                                       10870000
*                                                                       10880000
ANALYSE  DS    0H                                                       10890005
         BAL   14,LPOINT               TAPE AT BEGIN-OF-TAPE POSITION ? 10900005
*                                                                       10910005
         MWTO  ANAHDR                                                   10920005
         BAL   14,WTOTYPD              write header line                10930005
         SYSPRINT ASA=ASASK2                                            10931012
         LA    0,0                                                      10931112
         ST    0,ANAFID                reset counter                    10932012
*                                                                       10940005
ANA000A  DS    0H                                                       10941011
         OI    DTLFLG5,DTL5RBID                                         10950005
         LA    0,0                                                      10951009
         ST    0,ANABLKS               reset counter                    10960012
         MVC   ANAMIN,=H'32767'        set min blocksize                10970012
         STH   0,ANAMAX                set max blocksize                10980012
*                                                                       11000005
ANA010   DS    0H                                                       11010005
         TM    DTLFLG5,DTL5RBID        REQUEST BLOCK ID ?               11011011
         BNO   ANA010R                 NO ...                           11012011
         IOREQ CCWRBID                 READ BLOCK ID                    11016011
*                                                                       11017011
ANA010R  DS    0H                                                       11018011
         LM    0,1,ABUFFER                                              11020005
         STCM  1,7,CCWREAD+1           SET BUFFER ADDRESS               11030005
         STH   0,CCWREAD+6             SET BYTE COUNT                   11050005
         IOREQ CCWREAD,TM=ANATM        READ NEXT BLOCK                  11060005
         LTR   15,15                                                    11060114
         BNZ   ANA999                                                   11060214
         NI    DTLFLG2,255-DTL2ATM     RESET FLAG                       11061011
*                                                                       11070005
         TM    DTLFLG5,DTL5RBID        REQUEST BLOCK ID ?               11080005
         BNO   ANA010B                 NO ...                           11090005
         NI    DTLFLG5,255-DTL5RBID    RESET FLAG                       11100011
         L     1,ABUFFER+4                                              11100109
         MVC   ANABLK1,0(1)            SAVE 12 BYTES OF FIRST BLOCK     11101009
*                                                                       11170005
ANA010B  DS    0H                                                       11180005
         INCR  ANABLKS                 INCREASE BLOCK COUNTER           11190005
         L     0,ABUFFER               BUFFER LENGTH                    11200005
         SH    0,IOBCSW+5              - RESIDUAL BYTE COUNT            11210005
         CH    0,ANAMAX                New block greater than max ?     11220009
         BNH   ANA010I                 no ...                           11230009
         STH   0,ANAMAX                save new max blocksize           11240009
ANA010I  DS    0H                                                       11250005
         CH    0,ANAMIN                                                 11260005
         BH    ANA010                                                   11270005
         STH   0,ANAMIN                                                 11280005
         B     ANA010                                                   11310005
*                                                                       11311005
ANATM    DS    0H                                                       11610005
         NI    DTLFLG2,255-DTL2BTM     RESET FLAG                       11630005
         TM    DTLFLG2,DTL2ATM         TAPEMARK AFTER TAPEMARK ?        11641005
         BO    ANA090B                 YES ...                          11641105
         OI    DTLFLG2,DTL2ATM         SET FLAG                         11642005
         OI    DTLFLG5,DTL5RBID        REQUEST READ BLOCK ID            11650005
*                                                                       11650105
         MWTO  BLANK                                                    11651005
         MVC   WTYPD(2),=H'70'                                          11652005
*                                                                       11652105
         LA    0,1                                                      11653005
         A     0,ANAFID                INCREASE FILE NUMBER             11653109
         ST    0,ANAFID                                                 11653209
         CVD   0,D                     CONVERT TO DECIMAL               11653305
         OI    D+7,X'0F'                                                11653405
         MVC   WTYPD+2+4(6),PATTERN                                     11653509
         ED    WTYPD+2+4(6),D+5                                         11653609
*                                                                       11653705
         HEX   WTYPD+2+12(8),BLKID                                      11654009
*                                                                       11654105
         L     0,ANABLKS                                                11654211
         CVD   0,D                     CONVERT TO DECIMAL               11654505
         OI    D+7,X'0F'                                                11654605
         MVC   WTYPD+2+22(6),PATTERN                                    11654709
         ED    WTYPD+2+22(6),D+5                                        11654809
*                                                                       11654905
         LH    0,ANAMAX                                                 11655009
         CVD   0,D                     CONVERT TO DECIMAL               11655105
         OI    D+7,X'0F'                                                11655205
         MVC   WTYPD+2+29(6),PATTERN                                    11655309
         ED    WTYPD+2+29(6),D+5                                        11655409
*                                                                       11655505
         LH    0,ANAMIN                                                 11655609
         CVD   0,D                     CONVERT TO DECIMAL               11655705
         OI    D+7,X'0F'                                                11655805
         MVC   WTYPD+2+35(6),PATTERN                                    11655909
         ED    WTYPD+2+35(6),D+5                                        11656009
*                                                                       11656105
         HEX   WTYPD+2+44(8),ANABLK1+0(4)                               11656209
         HEX   WTYPD+2+53(8),ANABLK1+4(4)                               11656309
         HEX   WTYPD+2+62(8),ANABLK1+8(4)                               11657009
         BAL   14,WTOTYPD                                               11658005
         SYSPRINT                                                       11659005
         B     ANA000A                                                  11659111
*                                                                       11660005
ANA090B  DS    0H                                                       11661005
         MWTO  ANAEOV                                                   11670005
         IOREQ CCWRBID                 READ BLOCK ID                    11671006
         HEX   WTYPD+2+12(8),BLKID                                      11680009
         BAL   14,WTOTYPD                                               11690005
         SYSPRINT ASA=ASASK2                                            11710005
*        B     ANA000A                                                  11741018
*                                                                       11742014
ANA999   DS    0H                                                       11743014
         BAL   14,WTOTYPE                                               11743114
         B     CMD999                                                   11744014
*                                                                       11750005
ANAHDR   DC    C'ANA   File  Block Id  Blocks   Max   Min    12 Bytes oX11751009
               f 1st Block'                                             11752009
*              C'     .....  ........   .....  ..... .....   ........ . 11752110
*              ....... ........                                         11752209
ANAEOV   DC    C'            ________  Logical end of volume reached'   11752309
ANABLKS  DS    F                       NUMBER OF BLOCKS                 11753005
ANAMIN   DS    H                       MIN BLOCKSIZE                    11754005
ANAMAX   DS    H                       MAX BLOCKSIZE                    11755005
ANAFID   DS    F                       FILEID                           11756005
ANABLK1  DS    CL12                    12 BYTES OF FIRST BLOCK IN DATA  11757005
*                                                                       11758005
*                                                                       11759005
*                                                                       11760005
DVOLUME  DS    0H                                                       11770005
         TM    DTLFLG1,DTL1SL          STANDARD LABEL TAPE ?            11780000
         BO    DVOL010                 YES ...                          11790000
*        TM    DTLFLG1,DTL1AL          ISO/ANSI LABEL TAPE ?            11800000
*        BO    DVOL010                 YES ...                          11810000
         B     BADNL                                                    11820000
DVOL010  DS    0H                                                       11830000
         BAL   14,LPOINT               TAPE AT BEGIN-OF-TAPE POSITION ? 11840000
         BAL   14,GETVOL               GET VOLUME INFORMATION           11850000
         B     CMD999                                                   11860000
*                                                                       11870000
DLABEL   DS    0H                                                       11880000
         TM    DTLFLG1,DTL1SL          STANDARD LABEL TAPE ?            11890000
         BO    DLAB010                 YES ...                          11900000
*        TM    DTLFLG1,DTL1AL          ISO/ANSI LABEL TAPE ?            11910000
*        BO    DLAB010                 YES ...                          11920000
         B     BADNL                                                    11930000
DLAB010  DS    0H                                                       11940000
         BAL   14,LPOINT               CHECK IF TAPE AT LOAD POINT      11950000
SLHDR    DS    0H                      PROCESS STANDARD LABEL HEADER    11960000
         LM    0,1,ABUFFER                                              11970000
         STCM  1,7,CCWREAD+1           SET BUFFER ADDRESS               11980000
         STH   0,CCWREAD+6             SET BYTE COUNT                   11990000
         IOREQ CCWREAD,TM=SLEOL        READ NEXT BLOCK                  12000000
         LTR   15,15                                                    12001014
         BNZ   CMD999                                                   12002014
         USING LABEL,8                                                  12010000
         CLC   SLID,=C'HDR1'                                            12020000
         BE    SLH1                                                     12030000
*                                                                       12040000
         CLC   CNTNL,CDLRNG1           first label in range ?           12050000
         BL    SLHDR                   no ...                           12060000
         CLC   CNTNL,CDLRNG2           last label in range ?            12070000
         BH    SLEOV1                  no ...                           12080000
*                                                                       12090000
         CLC   SLID,=C'HDR2'                                            12100000
         BE    SLH2                                                     12110000
         CLC   SLLID,=C'UHL'                                            12120000
         BE    SLUH                                                     12130000
*        bad sl tape label                                              12140000
         B     SLHDR                                                    12150000
SLH1     DS    0H                                                       12160000
         OI    DTLFLG2,DTL2HDR1        SET FLAG                         12170000
*                                                                       12180000
         CLC   CNTNL,CDLRNG1           first label in range ?           12190000
         BL    SLHDR                   no ...                           12200000
         CLC   CNTNL,CDLRNG2           last label in range ?            12210000
         BH    SLEOV1                  no ...                           12220000
*                                                                       12230000
         INCR  HDR1CT                                                   12240000
         BAL   14,SLHDR1                                                12250000
         B     SLHDR                                                    12260000
SLH2     DS    0H                                                       12270000
         INCR  HDR2CT                                                   12280000
         BAL   14,SLHDR2                                                12290000
         B     SLHDR                                                    12300000
SLUH     DS    0H                                                       12310000
         INCR  UHLXCT                                                   12320000
         BAL   14,SLUHLX                                                12330000
         B     SLHDR                                                    12340000
*                                                                       12350000
SLEOL    DS    0H                      END OF LABEL RECORDS             12360000
         TM    DTLFLG2,DTL2EOV         LOGICAL END OF VOLUME REACHED ?  12370000
         BO    SLEOV                   YES ...                          12380000
         TM    DTLFLG2,DTL2HDR1        HDR1 HEADER READ ?               12390000
         BNO   SLEOV                   NO ...                           12400000
         INCR  CNTNL                                                    12410000
         IOREQ CCWFSPF                                                  12420000
         LTR   15,15                                                    12421014
         BNZ   CMD999                                                   12422014
         NI    DTLFLG2,255-DTL2TM+DTL2HDR1   RESET FLAGS                12430000
         INCR  CNTNL                                                    12440000
*                                                                       12450000
SLEOF    DS    0H                      PROCESS STANDARD LABEL TRAILER   12460000
         LM    0,1,ABUFFER                                              12470000
         STCM  1,7,CCWREAD+1           SET BUFFER ADDRESS               12480000
         STH   0,CCWREAD+6             SET BYTE COUNT                   12490000
         IOREQ CCWREAD,TM=SLEOFD       READ NEXT BLOCK                  12500000
         LTR   15,15                                                    12501014
         BNZ   CMD999                                                   12502014
         CLC   SLID,=C'EOV1'                                            12510000
         BE    SLV1                                                     12520000
         CLC   SLID,=C'EOV2'                                            12530000
         BE    SLV2                                                     12540000
*                                                                       12550000
         CLC   CNTNL,CDLRNG1           first label in range ?           12560000
         BL    SLEOF                   no ...                           12570000
*                                                                       12580000
         CLC   SLID,=C'EOF1'                                            12590000
         BE    SLF1                                                     12600000
         CLC   SLID,=C'EOF2'                                            12610000
         BE    SLF2                                                     12620000
         CLC   SLLID,=C'UTL'                                            12630000
         BE    SLUT                                                     12640000
*        bad sl tape label                                              12650000
         B     SLEOF                                                    12660000
SLEOFD   DS    0H                                                       12670000
         TM    DTLFLG2,DTL2EOV                                          12680000
         BO    SLEOV                                                    12690000
         INCR  CNTNL                                                    12700000
         B     SLHDR                                                    12710000
*                                                                       12720000
SLEOV    DS    0H                                                       12730000
         MWTO  WLEOV                                                    12740000
         BAL   14,WTOTYPD                                               12750000
         SYSPRINT ASA=ASASK3                                            12760000
*                                                                       12770000
SLEOV1   DS    0H                                                       12780000
         TM    CDLFLG1,CDL1SUM         SUMMARY DISPLAY REQUESTED ?      12790000
         BNO   SLEOV9                                                   12800000
         MWTO  WSUM01                                                   12810000
         BAL   14,WTOTYPD                                               12820000
         SYSPRINT ASA=ASASK3                                            12830000
*                                                                       12840000
         MWTO  WSUM02                                                   12850000
         NUMS  WTYPD+2+13,HDR1CT                                        12860000
         NUMS  WTYPD+2+27,HDR2CT                                        12870000
         NUMS  WTYPD+2+41,UHLXCT                                        12880000
         BAL   14,WTOTYPD                                               12890000
         SYSPRINT                                                       12900000
*                                                                       12910000
         MWTO  WSUM03                                                   12920000
         NUMS  WTYPD+2+13,EOF1CT                                        12930000
         NUMS  WTYPD+2+27,EOF2CT                                        12940000
         NUMS  WTYPD+2+41,UTLXCT                                        12950000
         BAL   14,WTOTYPD                                               12960000
         SYSPRINT                                                       12970000
*                                                                       12980000
         MWTO  WSUM04                                                   12990000
         NUMS  WTYPD+2+13,EOV1CT                                        13000000
         NUMS  WTYPD+2+27,EOV2CT                                        13010000
         BAL   14,WTOTYPD                                               13020000
         SYSPRINT                                                       13030000
*                                                                       13040000
SLEOV9   DS    0H                                                       13050000
         BAL   14,WTOTYPE                                               13060000
         B     CMD999                                                   13070000
*                                                                       13080000
SLF1     DS    0H                                                       13090000
         INCR  EOF1CT                                                   13100000
         BAL   14,SLHDR1                                                13110000
         B     SLEOF                                                    13120000
SLF2     DS    0H                                                       13130000
         INCR  EOF2CT                                                   13140000
         BAL   14,SLHDR2                                                13150000
         B     SLEOF                                                    13160000
SLV1     DS    0H                                                       13170000
         OI    DTLFLG2,DTL2EOV                                          13180000
         CLC   CNTNL,CDLRNG1           first label in range ?           13190000
         BL    SLEOF                   no ...                           13200000
         INCR  EOV1CT                                                   13210000
         BAL   14,SLHDR1                                                13220000
         B     SLEOF                                                    13230000
SLV2     DS    0H                                                       13240000
         OI    DTLFLG2,DTL2EOV                                          13250000
         CLC   CNTNL,CDLRNG1           first label in range ?           13260000
         BL    SLEOF                   no ...                           13270000
         INCR  EOV2CT                                                   13280000
         BAL   14,SLHDR2                                                13290000
         B     SLEOF                                                    13300000
SLUT     DS    0H                                                       13310000
         INCR  UTLXCT                                                   13320000
         BAL   14,SLUHLX                                                13330000
         B     SLEOF                                                    13340000
*                                                                       13350000
*                                                                       13360000
*                                                                       13370000
SLHDR1   DS    0H                      FORMAT HDR1/EOV1/EOF1            13380000
         ST    14,SLHDR114                                              13390000
         MWTO  WHDR101                                                  13400000
         MVC   WTYPD+2(4),H1ID                                          13410000
         MVC   WTYPD+2+28(17),H1DSID                                    13420000
         TM    CDLFLG1,CDL1DTL         DETAIL DISPLAY REQUESTED ?       13430000
         BNO   *+8                     NO ...                           13440000
         BAL   14,WTOTYPD                                               13450000
         CLEAR IOAREA                                                   13460000
         MVI   IOASA,ASASK3                                             13470000
         CLC   H1ID(4),=C'HDR1'                                         13480000
         BNE   SLH1010                                                  13490000
         MVI   IOASA,ASAPGE                                             13500000
SLH1010  DS    0H                                                       13510000
         LH    14,WTYPD                                                 13520000
         BCTR  14,0                                                     13530000
         MVC   IODATA+4(0),WTYPD+2                                      13540000
         EX    14,*-6                                                   13550000
         BAL   14,PRINT                                                 13560000
*                                                                       13570000
         TM    CDLFLG1,CDL1DTL         DETAIL DISPLAY REQUESTED ?       13580000
         BO    SLH1020                 YES ...                          13590000
         CLC   H1ID(4),=C'HDR1'                                         13600000
         BNE   SLH1010F                                                 13610000
*                                                                       13620000
         LA    0,70                                                     13630000
         STH   0,WTYPD                 set length                       13640000
         MVC   WTYPD+2+28+18(20),WHDR103+15                             13650000
         MVC   WTYPD+2+64(4),H1DSQN                                     13660000
         BAL   14,WTOTYPD                                               13670000
         B     SLH1020                                                  13680000
SLH1010F DS    0H                                                       13690000
         MWTO  WHDR106                                                  13700000
         MVC   WTYPD+2(4),H1ID                                          13710000
         MVC   WTYPD+2+26(1),H1DSSEC                                    13720000
         MVC   WTYPD+2+43(6),H1BLKCT                                    13730000
         BAL   14,WTOTYPD                                               13740000
*                                                                       13750000
SLH1020  DS    0H                                                       13760000
         MWTO  WHDR102                                                  13770000
         MVC   WTYPD+2+31(6),H1DSSN                                     13780000
         MVC   WTYPD+2+64(4),H1VSQN                                     13790000
         TM    CDLFLG1,CDL1DTL         DETAIL DISPLAY REQUESTED ?       13800000
         BNO   *+8                     NO ...                           13810000
         BAL   14,WTOTYPD                                               13820000
         SYSPRINT                                                       13830000
*                                                                       13840000
         MWTO  WHDR103                                                  13850000
         MVC   WTYPD+2+33(4),H1DSQN                                     13860000
         TM    CDLFLG1,CDL1DTL         DETAIL DISPLAY REQUESTED ?       13870000
         BNO   *+8                     NO ...                           13880000
         BAL   14,WTOTYPD                                               13890000
         SYSPRINT                                                       13900000
*                                                                       13910000
         MWTO  WHDR104                                                  13920000
         MVC   WTYPD+2+26(4),H1GNUM                                     13930000
         MVC   WTYPD+2+49(2),H1VNUM                                     13940000
         TM    CDLFLG1,CDL1DTL         DETAIL DISPLAY REQUESTED ?       13950000
         BNO   *+8                     NO ...                           13960000
         BAL   14,WTOTYPD                                               13970000
         SYSPRINT                                                       13980000
*                                                                       13990000
         MWTO  WHDR105                                                  14000000
         ICM   1,7,H1CREDT                                              14010000
         BAL   14,CENTURY                                               14020000
         STCM  1,15,WTYPD+2+22                                          14030000
         MVI   WTYPD+2+26,C'.'                                          14040000
         MVC   WTYPD+2+27(3),H1CREDT+3                                  14050000
         ICM   1,7,H1EXPDT                                              14060000
         BAL   14,CENTURY                                               14070000
         STCM  1,15,WTYPD+2+50                                          14080000
         MVI   WTYPD+2+54,C'.'                                          14090000
         MVC   WTYPD+2+55(3),H1EXPDT+3                                  14100000
         TM    CDLFLG1,CDL1DTL         DETAIL DISPLAY REQUESTED ?       14110000
         BNO   *+8                     NO ...                           14120000
         BAL   14,WTOTYPD                                               14130000
         SYSPRINT                                                       14140000
*                                                                       14150000
         MWTO  WHDR106                                                  14160000
         MVC   WTYPD+2+26(1),H1DSSEC                                    14170000
         MVC   WTYPD+2+43(6),H1BLKCT                                    14180000
         TM    CDLFLG1,CDL1DTL         DETAIL DISPLAY REQUESTED ?       14190000
         BNO   *+8                     NO ...                           14200000
         BAL   14,WTOTYPD                                               14210000
         SYSPRINT                                                       14220000
*                                                                       14230000
         MWTO  WHDR107                                                  14240000
         MVC   WTYPD+2+20(13),H1SYSCD                                   14250000
         TM    CDLFLG1,CDL1DTL         DETAIL DISPLAY REQUESTED ?       14260000
         BNO   *+8                     NO ...                           14270000
         BAL   14,WTOTYPD                                               14280000
         SYSPRINT                                                       14290000
****     BAL   14,WTOTYPE                                               14300000
*                                                                       14310000
         LA    1,BUFFER                                                 14320000
         BAL   14,PDUMPT                                                14330000
*                                                                       14340000
         L     14,SLHDR114                                              14350000
         BR    14                                                       14360000
SLHDR114 DS    F                                                        14370000
*                                                                       14380000
CENTURY  DS    0H                                                       14390000
         ICM   1,8,=C'2'                                                14400000
         CLM   1,4,=X'40'              B=19, 0=20, 1=21, ...            14410000
         BNER  14                                                       14420000
         ICM   1,12,=C'19'                                              14430000
         BR    14                                                       14440000
*                                                                       14450000
SLUHLX   DS    0H                      FORMAT UHLx/UTLx                 14460000
         ST    14,SLUHLX14                                              14470000
         MWTO  WUHLX01                                                  14480000
         MVC   WTYPD+2(4),UXID                                          14490000
         BAL   14,WTOTYPD                                               14500000
         SYSPRINT                                                       14510000
*                                                                       14520000
         LA    1,BUFFER                                                 14530000
         TM    CDLFLG1,CDL1DTL         DETAIL DISPLAY REQUESTED ?       14540000
         BNO   *+8                     NO ...                           14550000
         BAL   14,WTODUMPT                                              14560000
*                                                                       14570000
         LA    1,BUFFER                                                 14580000
         BAL   14,PDUMPT                                                14590000
*                                                                       14600000
         L     14,SLUHLX14                                              14610000
         BR    14                                                       14620000
SLUHLX14 DS    F                                                        14630000
*                                                                       14640000
*                                                                       14650000
*                                                                       14660000
SLHDR2   DS    0H                      FORMAT HDR2/EOV2/EOF2            14670000
         ST    14,SLHDR214                                              14680000
         MWTO  WHDR201                                                  14690000
         MVC   WTYPD+2(4),H2ID                                          14700000
         MVC   WTYPD+2+22(1),H2RECFM                                    14710000
         MVC   WTYPD+2+23(1),H2BLKATT                                   14720000
         MVC   WTYPD+2+24(1),H2CTLCH                                    14730000
         MVC   WTYPD+2+41(5),H2BLKLEN                                   14740000
         MVC   WTYPD+2+63(5),H2RECLEN                                   14750000
         CLC   H2ID,=C'HDR2'           HDR2 ?                           14760000
         BE    SLH2010                 YES ...                          14770000
         TM    CDLFLG1,CDL1DTL         DETAIL DISPLAY REQUESTED ?       14780000
         BNO   *+8                     NO ...                           14790000
SLH2010  BAL   14,WTOTYPD                                               14800000
         SYSPRINT ASA=ASASK2                                            14810000
*                                                                       14820000
         MWTO  WHDR202                                                  14830000
         MVC   WTYPD+2+22(1),H2DEN                                      14840000
         TM    CDLFLG1,CDL1DTL         DETAIL DISPLAY REQUESTED ?       14850000
         BNO   *+8                     NO ...                           14860000
         BAL   14,WTOTYPD                                               14870000
         SYSPRINT                                                       14880000
*                                                                       14890000
         MWTO  WHDR203                                                  14900000
         MVC   WTYPD+2+26(1),H2DSPOS                                    14910000
         TM    CDLFLG1,CDL1DTL         DETAIL DISPLAY REQUESTED ?       14920000
         BNO   *+8                     NO ...                           14930000
         BAL   14,WTOTYPD                                               14940000
         SYSPRINT                                                       14950000
*                                                                       14960000
         MWTO  WHDR204                                                  14970000
         MVC   WTYPD+2+36(17),H2JOB                                     14980000
         TM    CDLFLG1,CDL1DTL         DETAIL DISPLAY REQUESTED ?       14990000
         BO    SLH2040W                YES ...                          15000000
         CLC   H2ID,=C'HDR2'           HDR2 ?                           15010000
         BE    SLH2040S                YES ...                          15020000
         MVC   WTYPD+2(4),H2ID                                          15030000
SLH2040W BAL   14,WTOTYPD                                               15040000
SLH2040S DS    0H                                                       15050012
         MVC   WTYPD+2(4),=C'    '                                      15050112
         SYSPRINT                                                       15051012
*                                                                       15060000
         MWTO  WHDR205                                                  15070000
         MVC   WTYPD+2+33(2),H2TRTCH                                    15080000
         TM    CDLFLG1,CDL1DTL         DETAIL DISPLAY REQUESTED ?       15090000
         BNO   *+8                     NO ...                           15100000
         BAL   14,WTOTYPD                                               15110000
         SYSPRINT                                                       15120000
*                                                                       15130000
         MWTO  WHDR206                                                  15140000
         MVC   WTYPD+2+39(1),H2CKPTID                                   15150000
         TM    CDLFLG1,CDL1DTL         DETAIL DISPLAY REQUESTED ?       15160000
         BNO   *+8                     NO ...                           15170000
         BAL   14,WTOTYPD                                               15180000
         SYSPRINT                                                       15190000
*                                                                       15200000
         LA    1,BUFFER                                                 15210000
         BAL   14,PDUMPT                                                15220000
*                                                                       15230000
         L     14,SLHDR214                                              15240000
         BR    14                                                       15250000
SLHDR214 DS    F                                                        15260000
*                                                                       15270000
*                                                                       15280000
*                                                                       15290000
*                                                                       15300000
WTOTYPC  DS    0H                                                       15310000
         STM   14,2,WTYPCSA                                             15320000
         OI    DTLFLG3,DTL3WTOC                                         15330000
         BAL   14,SETIME                                                15340000
         TM    MYFLAG,TPG              running under TSO ?              15350000
         BO    WTYPC10                 yes ...                          15360000
         SR    0,0                                                      15370000
         WTO   TEXT=((WTYPCCL,C),(WTYPCLL,L),(WTYPCDL,D)),             X15380000
               CONSID=XCNID,                                           X15390000
               AREAID=A,                                               X15400000
               DESC=(8,9),                                             X15410000
               MCSFLAG=(NOCPY,RESP)                                     15420000
         ST    1,CONNECT                                                15430000
         B     WTYPC99                                                  15440000
WTYPC10  DS    0H                                                       15450000
         TPUT  WTYPCC,L'WTYPCC                                          15460000
         TPUT  WTYPCL,L'WTYPCL                                          15470000
WTYPC99  DS    0H                                                       15480000
         LM    14,2,WTYPCSA                                             15490000
         BR    14                                                       15500000
         SPACE 2                                                        15510000
SETIME   DS    0H                                                       15520000
         ST    14,SETIMER                                               15530000
         XC    TIMEDATE,TIMEDATE                                        15540000
         TIME  DEC,TIMEDATE,LINKAGE=SYSTEM,DATETYPE=DDMMYYYY            15550000
         MVC   WTYPCL+50(11),=X'F021206120206120202020'                 15560000
         ED    WTYPCL+50(11),DDMMYYYY                                   15570000
         MVI   WTYPCL+50,C' '                                           15580000
         MVC   WTYPCL+62(9),=X'F021207A20207A2020'                      15590000
         ED    WTYPCL+62(9),HHMMSSTH                                    15600000
         MVI   WTYPCL+62,C' '                                           15610000
         L     14,SETIMER                                               15620000
         BR    14                                                       15630000
SETIMER  DS    F                                                        15640000
         SPACE 3                                                        15650000
WTYPCSA  DS    5F                                                       15660000
WTYPCCL  DC    AL2(L'WTYPCC)                                            15670000
WTYPCC   DC    C'DTL  Display Tape Labels           '                   15680000
WTYPCLL  DC    AL2(L'WTYPCL)                                            15690000
WTYPCL   DC    C'DTL, by Christian Kulovits 1994     Version 2.1    __/X15700018
               __/____  __:__:__'                                       15710000
WTYPCDL  DC    AL2(L'WTYPCD)                                            15720000
WTYPCD   DC    C' '                                                     15730000
*                                                                       15740000
TIMEDATE DS    4F                                                       15750000
         ORG   TIMEDATE                                                 15760000
HHMMSSTH DS    F                                                        15770000
MIJU0000 DS    F                                                        15780000
DDMMYYYY DS    F                                                        15790000
         DS    F                                                        15800000
*                                                                       15810000
*                                                                       15820000
WTOTYPD  DS    0H                                                       15830000
         STM   14,2,WTYPDSA                                             15840000
         TM    DTLFLG3,DTL3WTOC        Control and label line send ?    15850000
         BO    WTYPD02                 yes ...                          15860000
         BAL   14,WTOTYPC                                               15870000
WTYPD02  DS    0H                                                       15880000
         TM    MYFLAG,TPG              running under TSO ?              15890000
         BO    WTYPD10                 yes ...                          15900000
         SR    0,0                                                      15910000
         WTO   TEXT=((WTYPD,D)),                                       X15920000
               CONNECT=CONNECT,                                        X15930000
               AREAID=A,                                               X15940000
               DESC=(8,9),                                             X15950000
               MCSFLAG=(NOCPY,RESP)                                     15960000
         B     WTYPD99                                                  15970000
WTYPD10  DS    0H                                                       15980000
         LH    0,WTYPD                                                  15990000
         TPUT  WTYPD+2,(0)                                              16000000
WTYPD99  DS    0H                                                       16010000
         LM    14,2,WTYPDSA                                             16020000
         BR    14                                                       16030000
WTYPDSA  DS    5F                                                       16040000
WTYPD    DC    H'0',CL70' '                                             16050000
*                                                                       16060000
*                                                                       16070000
WTOTYPE  DS    0H                                                       16080000
         NI    DTLFLG3,255-DTL3WTOC                                     16090000
         TM    MYFLAG,TPG              running under TSO ?              16100000
         BOR   14                      yes ...                          16110000
         STM   14,2,WTYPESA                                             16120000
         SR    0,0                                                      16130000
         WTO   TEXT=((BOTTOM,DE)),                                     X16140000
               CONNECT=CONNECT,                                        X16150000
               AREAID=A,                                               X16160000
               DESC=(8,9),                                             X16170000
               MCSFLAG=(NOCPY,RESP)                                     16180000
         LM    14,2,WTYPESA                                             16190000
         BR    14                                                       16200000
BOTTOM   DC    H'70',27C'-',C' Bottom of data ',27C'-'                  16210000
WTYPESA  DS    5F                                                       16220000
*                                                                       16230000
         SPACE 3                                                        16240000
*                                                                       16250000
*              R1  = A(LABEL)                                           16260000
*              R14 = RETURN ADDRESS                                     16270000
*                                                                       16280000
WTODUMPT DS    0H                                                       16290000
         STM   14,4,WDULSA                                              16300000
         LA    2,5                                                      16310000
         LA    3,0                                                      16320000
         LR    4,1                                                      16330000
         LA    0,68                                                     16340000
         STH   0,WTYPD                 set length of text               16350000
         MVI   WTYPD+2,C' '                                             16360000
         MVC   WTYPD+3(69),WTYPD+2                                      16370000
WDU010   DS    0H                                                       16380000
         STH   3,WDUOFF                                                 16390000
WDU012   DS    0H                                                       16400000
         HEX   WTYPD+2+7(4),WDUOFF                                      16410000
         HEX   WTYPD+2+13(8),0(4,4)                                     16420000
         HEX   WTYPD+2+22(8),4(4,4)                                     16430000
         HEX   WTYPD+2+31(8),8(4,4)                                     16440000
         HEX   WTYPD+2+40(8),12(4,4)                                    16450000
         MVI   WTYPD+2+50,C'*'                                          16460000
         MVC   WTYPD+2+51(16),0(4)                                      16470000
         MVI   WTYPD+2+67,C'*'                                          16480000
         L     14,=A(NONDISPL)                                          16490000
         TR    WTYPD+2+51(16),0(14)                                     16500000
         BAL   14,WTOTYPD                                               16510000
         LA    4,16(,4)                                                 16520000
         LA    3,16(,3)                                                 16530000
         BCT   2,WDU010                                                 16540000
         LM    14,4,WDULSA                                              16550000
         BR    14                                                       16560000
WDUOFF   DS    H                                                        16570000
WDULSA   DS    7A                                                       16580000
*                                                                       16590000
PDUMPT   DS    0H                                                       16600000
*                                                                       16610000
*              R1  = A(DATA)                                            16620000
*              R2  = L'DATA                                             16630000
*              R14 = RETURN ADDRESS                                     16640000
*                                                                       16650000
         STM   14,12,PDULSA                                             16660000
         LA    5,BUFFER                A(SOURCE)                        16670000
         L     2,ABUFFER               BUFFER LENGTH                    16680000
         SH    2,IOBCSW+5              - RESIDUAL BYTE COUNT            16690000
         LR    8,5                     A(SOURCE)                        16700000
         MVI   IOASA,ASASK2                                             16710000
*                                                                       16720000
PDU010   DS    0H                                                       16730000
         CLEAR IODATA                                                   16740000
         LR    14,5                                                     16750000
         SR    14,8                    GET CURRENT OFFSET               16760000
         HEX   IODATA+11(4),(14)                                        16770000
         LH    4,=H'32'                LENGTH TO CONVERT                16780000
         CR    2,4                     LAST LINE TO CONVERT ?           16790000
         BH    PDU012                  NO ...                           16800000
         LR    4,2                     SET LENGTH OF LAST LINE          16810000
*                                                                       16820000
PDU012   DS    0H                                                       16830000
         LA    6,IODATA+17             A(HEX TARGET)                    16840000
         LA    7,IODATA+92             A(CHAR TARGET)                   16850000
         LA    0,2                                                      16860000
PDU012A  DS    0H                                                       16870000
         LA    1,4                                                      16880000
PDU012B  DS    0H                                                       16890000
         LA    14,4                    GET LENGTH                       16900000
         CR    4,14                                                     16910000
         BH    PDU012B1                                                 16920000
         LR    14,4                                                     16930000
PDU012B1 DS    0H                                                       16940000
         BCTR  14,0                    PREPARE FOR EX                   16950000
         MVC   0(0,7),0(5)             MOVE CHAR DATA                   16960000
         EX    14,*-6                                                   16970000
         MVI   PDUHEX+15,X'0F'                                          16980000
         MVO   PDUHEX,0(0,5)                                            16990000
         EX    14,*-6                                                   17000000
         SLL   14,1                                                     17010000
         LA    14,1(,14)                                                17020000
         SLL   14,4                    MODIFY LL1 ONLY                  17030000
         UNPK  0(0,6),PDUHEX           MOVE HEX DATA                    17040000
         EX    14,*-6                                                   17050000
         LA    5,4(,5)                                                  17060000
         LA    6,9(,6)                                                  17070000
         LA    7,4(,7)                                                  17080000
         SH    4,=H'4'                 SHORT LINE COMPLETED ?           17090000
         BNP   PDU012C                 YES ...                          17100000
         BCT   1,PDU012B                                                17110000
         LA    6,1(,6)                                                  17120000
         BCT   0,PDU012A                                                17130000
PDU012C  DS    0H                                                       17140000
         L     15,=V(HEX)                                               17150000
         TR    IODATA+17(72),0(15)                                      17160000
         MVI   IODATA+91,C'*'                                           17170000
         L     14,=A(NONDISPL)                                          17180000
         TR    IODATA+92(32),0(14)                                      17190000
         MVI   IODATA+124,C'*'                                          17200000
         BAL   14,PRINT                                                 17210000
         MVI   IOASA,ASASK1                                             17220000
*                                                                       17230000
         SH    2,=H'32'                ALL LINES COMPLETED ?            17240000
         BP    PDU010                  NO ...                           17250000
*                                                                       17260000
         LM    14,12,PDULSA                                             17270000
         BR    14                                                       17280000
*                                                                       17290000
PDULSA   DS    16A                                                      17300000
PDUHEX   DS    PL16                                                     17310000
*                                                                       17320000
NEWPAGE  DS    0H                                                       17330000
         ST    14,NPG14                                                 17340000
         CLEAR IOHAREA                                                  17350000
         MVI   IOHASA,ASAPGE                                            17360000
         MVC   IOHDATA(L'IOHDR),IOHDR                                   17370000
         MVC   IOHDATA+116(4),=C'Page'                                  17380000
         LA    0,4                                                      17390000
         STH   0,LINENO                RESET LINE NUMBER                17400000
         LA    0,1                                                      17410000
         AH    0,PAGENO                INCREASE PAGE NUMBER             17420000
         STH   0,PAGENO                                                 17430000
         CVD   0,D                     CONVERT TO DECIMAL               17440000
         OI    D+7,X'0F'                                                17450000
         MVC   IOHDATA+121(6),PATTERN                                   17460000
         ED    IOHDATA+121(6),D+5                                       17470000
         PUT   SYSPRINT,IOHAREA                                         17480000
         CLEAR IOHAREA                                                  17490000
         MVI   IOHASA,ASASK3                                            17500000
         PUT   SYSPRINT,IOHAREA                                         17510000
         L     14,NPG14                                                 17520000
         BR    14                                                       17530000
NPG14    DS    F                                                        17540000
PAGENO   DC    H'0'                                                     17550000
LINENO   DC    H'99'                                                    17560000
PATTERN  DC    X'402020202120'                                          17570000
MAXLINES DC    H'65'                                                    17580000
IOHAREA  DS    0CL132                                                   17590000
IOHASA   DS    CL1                                                      17600000
IOHDATA  DS    CL131                                                    17610000
IOHDR    DC    C'DTL, by Christian Kulovits 1994     Version 2.1'       17620018
*                                                                       17630000
MWTO     DS    0H                                                       17640000
         MVI   WTYPD+2,C' '                                             17650000
         MVC   WTYPD+3(69),WTYPD+2     clear text in WTO list form      17660000
         STH   15,WTYPD                set length of new text           17670000
         BCTR  15,0                                                     17680000
         MVC   WTYPD+2(0),0(1)         move new text                    17690000
         EX    15,*-6                                                   17700000
         BR    14                                                       17710000
*                                                                       17720000
WTO2PRT  DS    0H                                                       17730000
         STM   14,2,PRTSA                                               17740000
         MVI   IODATA,C' '                                              17750014
         MVC   IODATA+1(L'IODATA-1),IODATA                              17760014
         LH    1,WTYPD                                                  17780000
         BCTR  1,0                                                      17790000
         MVC   IODATA+4(0),WTYPD+2                                      17800000
         EX    1,*-6                                                    17810000
         B     PRINT1                                                   17820000
*                                                                       17830000
PRINT    DS    0H                                                       17840000
         STM   14,2,PRTSA                                               17850000
PRINT1   DS    0H                                                       17860000
         TM    SYSPRINT+DCBOFLGS-IHADCB,DCBOFOPN DCB IS OPEN ?          17870000
         BNO   PRT099                  NO ...                           17880000
         CLI   IOASA,ASAPGE                                             17890000
         BE    PRTPGE                                                   17900000
         CLI   IOASA,ASASK1                                             17910000
         BE    PRTSK1                                                   17920000
         CLI   IOASA,ASASK2                                             17930000
         BE    PRTSK2                                                   17940000
         CLI   IOASA,ASASK3                                             17950000
         BE    PRTSK3                                                   17960000
         CLI   IOASA,ASANSK                                             17970000
         BE    PRTNSK                                                   17980000
         MVI   IOASA,ASASK1                                             17981014
         B     PRTSK1                                                   17990000
PRTPGE   DS    0H                                                       18000000
         BAL   14,NEWPAGE                                               18010000
         MVI   IOASA,ASASK1                                             18020000
         B     PRT094                                                   18030000
PRTSK1   DS    0H                                                       18040000
         LA    0,1                                                      18050000
         B     PRT090                                                   18070000
PRTSK2   DS    0H                                                       18080000
         LA    0,2                                                      18090000
         B     PRT090                                                   18110000
PRTSK3   DS    0H                                                       18120000
         LA    0,3                                                      18130000
         B     PRT090                                                   18150000
PRTNSK   DS    0H                                                       18160000
         LH    0,LINENO                                                 18170000
         B     PRT092                                                   18180000
PRT090   DS    0H                                                       18190000
         AH    0,LINENO                                                 18191012
         CH    0,MAXLINES                                               18200000
         BNH   PRT092                                                   18210000
         BAL   14,NEWPAGE                                               18220000
         MVI   IOASA,ASASK1                                             18230000
         B     PRT094                                                   18240000
PRT092   DS    0H                                                       18250000
         STH   0,LINENO                                                 18260000
PRT094   DS    0H                                                       18270000
         PUT   SYSPRINT,IOAREA                                          18280000
         MVI   IOASA,ASASK1                                             18290000
PRT099   DS    0H                                                       18300000
         LM    14,2,PRTSA                                               18310000
         BR    14                                                       18320000
PRTSA    DS    5F                                                       18330000
*                                                                       18340000
         EJECT                                                          18350000
*---------------------------------------------------------------------* 18360000
*        Perform EXCP processing                                        18370000
*---------------------------------------------------------------------* 18380000
TPREQ    DS    0H                                                       18390000
         SR    15,15                   PRESET RETURN CODE               18391016
         TM    MYFLAG,NOMOUNT                                           18400000
         BOR   14                                                       18410000
         STM   14,13,TPR16F                                             18420000
         ST    1,IOBSTART              SAVE START OF CHANNEL PGM        18430000
TPR001A  DS    0H                                                       18440000
         NI    DTLFLG2,255-DTL2TM      CLEAR TM FLAG                    18450000
         XC    TPECB,TPECB             CLEAR ECB                        18460000
*                                                                       18470001
         LA    0,IOBE                                                   18480001
         OI    IOBFLAG4,IOBCEF                                          18490001
         XC    IEDBSNS,IEDBSNS                                          18500001
*                                                                       18500114
         OI    TAPE+DCBIFLGS-IHADCB,DCBIFIOE                            18500315
         OI    IOBEERPM,IOBEPMSG       SET INTERMEDIATE ERP PROCESSING  18501014
*                                                                       18510001
         EXCP  IOB                     EXECUTE CHANNEL PROGRAM          18520000
         WAIT  ECB=TPECB                                                18530000
*                                                                       18540001
         LH    0,IOBCSW+5              GET RESIDUAL BYTE COUNT          18550000
TPR001C  DS    0H                                                       18560000
         CLI   TPECB,X'7F'             NORMAL COMPLETION ?              18570000
         BE    TPR090                  YES ...                          18580000
         CLI   TPECB,X'41'             PERMANENT I/O ERROR ?            18590000
         BE    TPR041                  YES ...                          18600000
         CLI   TPECB,X'44'             PREVIOUS CCW HAVE PERM ERROR ?   18610000
         BE    TPR001A                 YES ... RETRY INTERCEPTED CCW    18620000
         EX    0,*                                                      18630000
TPR041   DS    0H                      PERMANENT I/O ERROR !!           18640000
         TM    IOBCSW+3,X'02'          UNIT CHECK ?                     18650000
         BO    TPR041S                 YES ...                          18660000
         TM    IOBCSW+3,X'01'          UNIT EXCEPTION, EOF ?            18670000
         BNO   TPR041E                 NO ...                           18680000
TPR041TM DS    0H                                                       18690000
         OI    DTLFLG2,DTL2TM          SET TAPEMARK SWITCH              18700000
         LM    14,12,TPR16F                                             18710000
         XR    14,14                                                    18720000
         ICM   14,7,TAPE+DCBEODA-IHADCB   GET EOD ADDRESS               18730000
         LTR   14,14                                                    18740000
         BNZR  14                                                       18750000
         L     14,TPR16F                                                18760000
         BR    14                                                       18770000
*                                                                       18771014
TPR041E  DS    0H                      UNIT EXCEPTION                   18780000
         OI    DTLFLG2,DTL2PIO         SET FLAG                         18790000
         MWTO  BLANK                                                    18800000
         BAL   14,WTOTYPD                                               18810000
         MWTO  TPPIO                                                    18820000
         BAL   14,WTOTYPD                                               18830000
         SYSPRINT ASA=ASASK3                                            18840000
         BAL   14,WTOTYPE                                               18850000
         LA    15,8                    rc=8   permanent io error        18851014
         ST    15,TPR16F+4                                              18852014
         B     TPR090                                                   18853014
**       B     CMD999                                                   18860014
*                                                                       18870000
TPR041S  DS    0H                      UNIT CHECK !!                    18880000
         MWTO  TPRUCK                                                   18890000
         MVC   WTYPD+2+21(3),UNIT                                       18900000
         BAL   14,WTOTYPD                                               18910000
         SYSPRINT ASA=ASASK3                                            18920000
*                                                                       18930000
         MWTO  BLANK                                                    18940000
         MVC   WTYPD(2),=H'70'                                          18950000
         MVC   WTYPD+2+7(3),=C'IOB'                                     18960000
         HEX   WTYPD+2+14(8),IOB+0(4)                                   18970000
         HEX   WTYPD+2+23(8),IOB+4(4)                                   18980000
         HEX   WTYPD+2+32(8),IOB+8(4)                                   18990000
         HEX   WTYPD+2+41(8),IOB+12(4)                                  19000000
         BAL   14,WTOTYPD                                               19010000
         SYSPRINT                                                       19020000
*                                                                       19030000
         MWTO  BLANK                                                    19040000
         MVC   WTYPD(2),=H'70'                                          19050000
         HEX   WTYPD+2+14(8),IOB+16(4)                                  19060000
         HEX   WTYPD+2+23(8),IOB+20(4)                                  19070000
         HEX   WTYPD+2+32(8),IOB+24(4)                                  19080000
         HEX   WTYPD+2+41(8),IOB+28(4)                                  19090000
         BAL   14,WTOTYPD                                               19100000
         SYSPRINT                                                       19110000
*                                                                       19120000
         MWTO  BLANK                                                    19130000
         MVC   WTYPD(2),=H'70'                                          19140000
         MVC   WTYPD+2+7(3),=C'CCW'                                     19150000
         L     2,IOBSTART                                               19160000
TPR041SC DS    0H                                                       19170000
         HEX   WTYPD+2+14(8),0(4,2)                                     19180000
         HEX   WTYPD+2+23(8),4(4,2)                                     19190000
         BAL   14,WTOTYPD                                               19200000
         SYSPRINT                                                       19210000
*                                                                       19220000
         TM    4(2),CC                 CHAINED CCW ?                    19230000
         BNO   TPR041SS                NO ...                           19240000
         LA    2,8(,2)                 POINT TO NEXT CCW                19250000
         MWTO  BLANK                                                    19260000
         B     TPR041SC                                                 19270000
*                                                                       19280000
TPR041SS DS    0H                                                       19290000
*        LA    1,CCWSNS                ISSUE SENSE COMMAND              19300001
*        ST    1,IOBSTART                                               19310001
*        XC    TPECB,TPECB             CLEAR ECB                        19320001
*        EXCP  IOB                     EXECUTE CHANNEL PROGRAM          19330001
*        WAIT  ECB=TPECB                                                19340001
*                                                                       19350000
         MWTO  BLANK                                                    19360000
         MVC   WTYPD(2),=H'70'                                          19370000
         MVC   WTYPD+2+7(5),=C'SENSE'                                   19380000
         HEX   WTYPD+2+14(8),IEDBSN00(4)                                19390001
         HEX   WTYPD+2+23(8),IEDBSN04(4)                                19400001
         HEX   WTYPD+2+32(8),IEDBSN08(4)                                19410001
         HEX   WTYPD+2+41(8),IEDBSN12(4)                                19420001
         BAL   14,WTOTYPD                                               19430000
         SYSPRINT                                                       19440000
*                                                                       19450000
         MWTO  BLANK                                                    19460000
         MVC   WTYPD(2),=H'70'                                          19470000
         HEX   WTYPD+2+14(8),IEDBSN16(4)                                19480001
         HEX   WTYPD+2+23(8),IEDBSN20(4)                                19490001
         HEX   WTYPD+2+32(8),IEDBSN24(4)                                19500001
         HEX   WTYPD+2+41(8),IEDBSN28(4)                                19510001
         BAL   14,WTOTYPD                                               19520000
         SYSPRINT                                                       19530000
         BAL   14,WTOTYPE                                               19540000
**       TM    MYFLAG,CMDSCAN                                           19550014
**       BO    CMD999                                                   19560014
**       B     WAIT                    >>>>>> ?????                     19570014
         LA    15,12                   rc=12  unit check                19571014
         ST    15,TPR16F+4                                              19572014
*                                                                       19580000
TPR090   DS    0H                                                       19590000
         LM    14,12,TPR16F                                             19600000
         BR    14                                                       19610000
TPR16F   DS    16F                                                      19620000
*                                                                       19630000
TPRUCK   DC    C'       Unit check on ___'                              19640000
TPPIO    DC    C'I/O    Permanent I/O error on file IEFRDER'            19650000
*                                                                       19660000
TPECB    DS    F                                                        19670000
*                                                                       19680001
IOB      DS    0XL32                                                    19690001
IOBFLAG1 DC    X'42'     FLAG BYTE 1                                    19700001
IOBDATCH EQU   X'80' -   DATA CHAINING USED IN CHANNEL PROGRAM          19710001
IOBCMDCH EQU   X'40' -   COMMAND CHAINING USED IN CHANNEL PROGRAM       19720001
IOBERRTN EQU   X'20' -   ERROR ROUTINE IS IN CONTROL                    19730001
IOBRPSTN EQU   X'10' -   DEVICE IS TO BE REPOSITIONED                   19740001
IOBCYCCK EQU   X'08' -   CYCLIC REDUNDANCY CHECK (CRC) NEEDED (TAPE)    19750001
IOBFCREX EQU   X'08' -   FETCH COMMAND RETRY EXIT (DIRECT ACCESS)       19760001
IOBIOERR EQU   X'04' -   EXCEPTIONAL CONDITION.  AFTER THE ERROR        19770001
*                        ROUTINE RETURNS AND THIS BIT IS ON, THE ERROR  19780001
*                        IS CONSIDERED PERMANENT.                       19790001
IOBUNREL EQU   X'02' -   IOB UNRELATED FLAG (I.E., NONSEQUENTIAL)       19800001
IOBRSTRT EQU   X'01' -   IF 1, RESTART ADDRESS IN IOB TO BE USED.       19810001
*                        IF 0, START.  (OS/VS1)                  MDC034 19820001
IOBSPSVC EQU   X'01' -   FOR SAM/PAM, SET BY SVC IF I/O APPENDAGE       19830001
*                        SHOULD NOT PROCESS INTERRUPT (OS/VS2)   MDC035 19840001
IOBFLAG2 DC    X'00'     FLAG BYTE 2                                    19850001
IOBHALT  EQU   X'80' -   HALT I/O HAS BEEN ISSUED BY SVC PURGE ROUTINE  19860001
IOBSENSE EQU   X'40' -   SENSE WILL NOT BE PERFORMED UNTIL THE DEVICE   19870001
*                        IS FREE                                        19880001
IOBPURGE EQU   X'20' -   IOB HAS BEEN PURGED TO ALLOW I/O ACTIVITY TO   19890001
*                        QUIESCE.  (OS/VS1)                      MDC046 19900001
IOBRRT3  EQU   X'20' -   TYPE 3 RELATED REQUEST (OS/VS2)         MDC048 19910001
IOBRDHA0 EQU   X'10' -   HOME ADDRESS (R0) RECORD IS TO BE READ.  SEEK  19920001
*                        COMMAND NOT NEEDED.  (OS/VS1)           MDC047 19930001
IOBRRT2  EQU   X'10' -   TYPE 2 RELATED REQUEST (OS/VS2)         MDC049 19940001
IOBALTTR EQU   X'08' -   NO TEST FOR OUT-OF-EXTENT.  AN ALTERNATE TRACK 19950001
*                        IS IN USE.                                     19960001
IOBSKUPD EQU   X'04' -   SEEK ADDRESS IS BEING UPDATED.  CYLINDER END   19970001
*                        OR FILE MASK VIOLATION HAS OCCURRED.           19980001
IOBSTATO EQU   X'02' -   DEVICE END STATUS HAS BEEN OR'ED WITH CHANNEL  19990001
*                        END STATUS  (GRAPHICS DEVICE)                  20000001
IOBPNCH  EQU   X'01' -   ERROR RECOVERY IN CONTROL FOR A 2540 CARD      20010001
*                        PUNCH WITH THREE BUFFERS  (QSAM)               20020001
*                        RESETPL MACRO INSTRUCTION WAS USED  (BTAM)     20030001
IOBSENS0 DS    B -       FIRST SENSE BYTE                               20040001
IOBS0B0  EQU   X'80' -   BIT 0 (DEVICE DEPENDENT)                       20050001
IOBS0B1  EQU   X'40' -   BIT 1 (DEVICE DEPENDENT)                       20060001
IOBS0B2  EQU   X'20' -   BIT 2 (DEVICE DEPENDENT)                       20070001
IOBS0B3  EQU   X'10' -   BIT 3 (DEVICE DEPENDENT)                       20080001
IOBS0B4  EQU   X'08' -   BIT 4 (DEVICE DEPENDENT)                       20090001
IOBS0B5  EQU   X'04' -   BIT 5 (DEVICE DEPENDENT)                       20100001
IOBS0B6  EQU   X'02' -   BIT 6 (DEVICE DEPENDENT)                       20110001
IOBS0B7  EQU   X'01' -   BIT 7 (DEVICE DEPENDENT)                       20120001
IOBSNSC9 EQU   X'01' -   CHANNEL 9 SENSED IN CARRIAGE TAPE              20130001
IOBSENS1 DS    B -       SECOND SENSE BYTE                              20140001
IOBS1B0  EQU   X'80' -   BIT 0 (DEVICE DEPENDENT)                       20150001
IOBS1B1  EQU   X'40' -   BIT 1 (DEVICE DEPENDENT)                       20160001
IOBS1B2  EQU   X'20' -   BIT 2 (DEVICE DEPENDENT)                       20170001
IOBS1B3  EQU   X'10' -   BIT 3 (DEVICE DEPENDENT)                       20180001
IOBS1B4  EQU   X'08' -   BIT 4 (DEVICE DEPENDENT)                       20190001
IOBS1B5  EQU   X'04' -   BIT 5 (DEVICE DEPENDENT)                       20200001
IOBS1B6  EQU   X'02' -   BIT 6 (DEVICE DEPENDENT)                       20210001
IOBS1B7  EQU   X'01' -   BIT 7 (DEVICE DEPENDENT)                       20220001
IOBECBPT DS    0A -      ADDRESS OF ECB TO BE POSTED ON I/O COMPLETION  20230001
IOBECBCC DS    CL1 -     COMPLETION CODE FOR AN I/O REQUEST.  THIS CODE 20240001
*                        WILL APPEAR IN THE FIRST BYTE OF AN ECB.       20250001
IOBECBPB DC    AL3(TPECB) ADDRESS OF THE ECB TO BE POSTED UPON THE      20260001
*                        COMPLETION OF AN I/O EVENT.  FOR BSAM/BPAM,    20270001
*                        ECB IS IN THE DECB.  FOR QSAM, ECB IS IN THE   20280001
*                        QSAM PREFIX OF THE IOB.                        20290001
IOBFLAG3 DS    0B -      I/O SUPERVISOR ERROR ROUTINE FLAG BYTE         20300001
*                        (DEVICE DEPENDENT)                             20310001
IOBFL3   DS    B -       FLAG 3 - STATUS ERROR COUNTS FOR MAGNETIC      20320001
*                        DOCUMENT READER (3890) OR FLAGS FOR 3800       20330001
*                        (OS/VS1)  (MDC307)                    õX50AD9A 20340001
IOBCCC   EQU   X'80' -   CHANNEL CONTROL CHECK ERROR COUNT (3890)       20350001
*                                                                MDC038 20360001
IOBICC   EQU   X'40' -   INTERFACE CONTROL CHECK ERROR COUNT (3890)     20370001
*                                                                MDC039 20380001
IOBCDC   EQU   X'20' -   CHANNEL DATA CHECK ERROR (3890)         MDC040 20390001
IOBACU   EQU   X'10' -   ATTENTION/CONTROL UNIT ERROR (3890)     MDC041 20400001
IOBCNC   EQU   X'08' -   CHAIN CHECK ERROR (3890)                MDC042 20410001
IOBSDR   EQU   X'08' -   STATISTICS ONLY FLAG (3800) (MDC306)  õX50AD9A 20420001
IOBMSG   EQU   X'04' -   MESSAGE FLAG (3890 OR 3800) (MDC308)  õX50AD9A 20430001
IOBICL   EQU   X'02' -   INCORRECT LENGTH ERROR (3890)           MDC020 20440001
IOBJAM   EQU   X'02' -   SET ON WHEN JES SUBSYSTEM HAS DETECTED A       20450001
*                        PAPER JAM SO 3800 ERP WILL SUPPRESS ITS        20460001
*                        INTERVENTION REQUIRED MESSAGE (3800)           20470001
*                        (MDC330)                              õX50AD9A 20480001
IOBLOG   EQU   X'01' -   LOG OUT FLAG (3890 OR 3800) (MDC309)  õX50AD9A 20490001
IOBCSW   DS    0CL7 -    LOW-ORDER SEVEN BYTES OF THE LAST CSW THAT     20500001
*                        REFLECTS THE STATUS FOR THIS REQUEST           20510001
IOBIOCSW DS    0CL5 -    LOW-ORDER BYTES OF CSW FOR MAGNETIC DOCUMENT   20520001
*                        READER (3890) (OS/VS1)                  MDC022 20530001
IOBCMDA  DS    AL3 -     COMMAND ADDRESS (3890)                  MDC023 20540001
IOBSTBYT DS    0BL2 -    STATUS BITS 32-47 (3890)                MDC024 20550001
IOBUSTAT DS    B -       CSW UNIT STATUS FLAGS (3800) (MDC311) õZ40MP9A 20560001
IOBUSB0  EQU   X'80' -   ATTENTION  (MDC312)                   õZ40MP9A 20570001
IOBUSB1  EQU   X'40' -   STATUS MODIFIER  (MDC313)             õZ40MP9A 20580001
IOBUSB2  EQU   X'20' -   CONTROL UNIT END  (MDC314)            õZ40MP9A 20590001
IOBUSB3  EQU   X'10' -   BUSY  (MDC315)                        õZ40MP9A 20600001
IOBUSB4  EQU   X'08' -   CHANNEL END  (MDC316)                 õZ40MP9A 20610001
IOBUSB5  EQU   X'04' -   DEVICE END  (MDC317)                  õZ40MP9A 20620001
IOBUSB6  EQU   X'02' -   UNIT CHECK  (MDC318)                  õZ40MP9A 20630001
IOBUSB7  EQU   X'01' -   UNIT EXCEPTION  (MDC319)              õZ40MP9A 20640001
IOBCSTAT DS    B -       CSW CHANNEL STATUS FLAGS (3800)                20650001
*                        (MDC320)                              õZ40MP9A 20660001
IOBCSB0  EQU   X'80' -   PROGRAM CONTROL INTERRUPT  (MDC321)   õZ40MP9A 20670001
IOBCSB1  EQU   X'40' -   INCORRECT LENGTH  (MDC322)            õZ40MP9A 20680001
IOBCSB2  EQU   X'20' -   PROGRAM CHECK  (MDC323)               õZ40MP9A 20690001
IOBCSB3  EQU   X'10' -   PROTECTION CHECK  (MDC324)            õZ40MP9A 20700001
IOBCSB4  EQU   X'08' -   CHANNEL DATA CHECK  (MDC325)          õZ40MP9A 20710001
IOBCSB5  EQU   X'04' -   CHANNEL CONTROL CHECK  (MDC326)       õZ40MP9A 20720001
IOBCSB6  EQU   X'02' -   INTERFACE CONTROL CHECK  (MDC327)     õZ40MP9A 20730001
IOBCSB7  EQU   X'01' -   CHAINING CHECK  (MDC328)              õZ40MP9A 20740001
         DS    XL2 -     LAST TWO BYTES OF IOBCSW                       20750001
IOBSTART DS    0A -      ADDRESS OF CHANNEL PROGRAM TO BE EXECUTED      20760001
IOBSIOCC DS    B -       SIO CODE.  BITS 2 AND 3 CONTAIN CONDITION CODE 20770001
*                        RETURNED AFTER EXECUTION OF SIO INSTRUCTION    20780001
*                        FOR THIS I/O EVENT.                            20790001
IOBSTRTB DS    AL3 -     ADDRESS OF CHANNEL PROGRAM TO BE EXECUTED      20800001
IOBDCBPT DS    0A -      ADDRESS OF DCB ASSOCIATED WITH THIS IOB        20810001
IOBFLAG4 DC    X'00'     FLAG BYTE                               MDC011 20820001
IOBGDPOL EQU   X'80' -   RE-ENTER SIO APPENDAGE FOR OLTEP GUARANTEED    20830001
*                        DEVICE PATH                             MDC012 20840001
IOBCC3WE EQU   X'40' -   USER REQUESTS THAT IOS POST A X'6D' FOR A      20850001
*                        CONDITION CODE 3 ON ATTEMPTED I/O OPERATIONS   20860001
*                        (OS/VS2)  (MDC310)                    õZ309P9A 20870001
IOBPMERR EQU   X'20' -   VTAM SETS THIS BIT ON TO INDICATE TO IOS THAT  20880001
*                        VTAM SHOULD BE POSTED WITH A PERMANENT I/O     20890001
*                        ERROR BECAUSE ALL ALTERNATE PATHS TO THE 3705  20900001
*                        HAVE BEEN TRIED (OS/VS1)  (MDC329)    õX04BH9A 20910001
IOBCEF   EQU   X'10' -   IOB COMMON EXTENSION IS AVAILABLE         õ02C 20920001
IOBRSV41 EQU   X'08',,C'X' - RESERVED                                   20930001
IOBRSV42 EQU   X'04',,C'X' - RESERVED                                   20940001
IOBJES3I EQU   X'02' -   JES3 INTERVENTION REQUIRED NOTIFICATION.       20950001
*                        SETTING THIS BIT WILL RESULT IN TURNING ON BIT 20960001
*                        IOSPGDPX IN THE IOSB.  (OS/VS2)                20970001
*                        (MDC305)                              õY02BP9A 20980001
IOBRSV44 EQU   X'01',,C'X' - RESERVED                                   20990001
IOBDCBPB DC    AL3(TAPE) ADDRESS OF DCB ASSOCIATED WITH THIS IOB        21000001
IOBRESTR DS    0A -      AFTER SVC 16 (PURGE) - QUIESCE - ADDRESS OF    21010001
*                        THE NEXT IOB IN THE PURGE CHAIN.  (LAST IOB IN 21020001
*                        THE CHAIN, BYTE 4 IS FF.)                      21030001
*                        DURING I/O SUPERVISOR WRITE-TO-OPERATOR        21040001
*                        ROUTINE CONTROL - CCHH PART OF THE ADDRESS OF  21050001
*                        A DEFECTIVE TRACK.                             21060001
*                        DURING I/O ERROR CORRECTION (MEANINGFUL ONLY   21070001
*                        IF BIT 3 IN THE IOBFLAG1 FIELD IS ON) -        21080001
*                        ADDRESS OF THE CHANNEL PROGRAM USED TO CORRECT 21090001
*                        AN ERROR CONDITION.                            21100001
*                        AFTER I/O ERROR CORRECTION - IF A CHANNEL      21110001
*                        PROGRAM IS RESTARTED THROUGH A CCW OTHER THAN  21120001
*                        THE ONE POINTED TO BY THE IOBSTART FIELD, ITS  21130001
*                        ADDRESS IS HERE.                               21140001
IOBREPOS DS    CL1 -     DURING I/O ERROR CORRECTION (MEANINGFUL ONLY   21150001
*                        IF BIT 3 IN THE IOBFLAG1 FIELD IS ON) FOR      21160001
*                        MAGNETIC TAPE ONLY - THE CONTROL COMMAND       21170001
*                        (BSR, FSR, ERG) REQUIRED TO REPOSITION OVER A  21180001
*                        BLOCK.                                         21190001
IOBRSTRB DS    AL3 -     SAME AS IOBRESTR ABOVE                         21200001
IOBINCAM DS    0H -      QSAM, BSAM, EXCP ACCESS METHOD -- NORMAL       21210001
*                        SCHEDULING - VALUE USED TO INCREMENT BLOCK     21220001
*                        COUNT FIELD IN DCB FOR MAGNETIC TAPE.          21230001
*                        CHAINED SCHEDULING - ZEROS.                    21240001
*                        QSAM, BSAM -- OPERATION CODE OF WRITE CCW WHEN 21250001
*                        A USASI CONTROL CHARACTER AND NO DATA IS TO BE 21260001
*                        WRITTEN (PRINTER AND CARD PUNCH ONLY)          21270001
IOBBTAMF DC    X'00'     FLAG BYTE FOR BTAM                             21280001
IOBPRMER EQU   X'80' -   SAD OR ENABLE ISSUED BY OPEN RESULTED IN A     21290001
*                        PERMANENT I/O ERROR                            21300001
IOBINUSE EQU   X'40' -   THIS IOB IS CURRENTLY IN USE BY AN I/O         21310001
*                        OPERATION                                      21320001
IOBRSV14 EQU   X'20',,C'X' RESERVED                                     21330001
IOBRSV15 EQU   X'10',,C'X' RESERVED                                     21340001
IOBRSV16 EQU   X'08',,C'X' RESERVED                                     21350001
IOBRSV17 EQU   X'04',,C'X' RESERVED                                     21360001
IOBRFTMG EQU   X'02' -   A REQUEST-FOR-TEST MESSAGE RECEIVED FROM A     21370001
*                        REMOTE 3270 DISPLAY STATION             ICB478 21380001
IOBOLTST EQU   X'01' -   LINE IS UNDER ON-LINE TEST OPERATION           21390001
IOBRSV19 DC    X'00'     RESERVED                                       21400001
*                                                                       21410001
*                                                                       21420001
*                                                                       21430001
IOBE     DS    0F                                                       21440001
IOBEID   DC    C'IOBE'                 Eye catcher.                     21450001
IOBEVERS DC    X'01'                   Version number.                  21460001
IOBEFLG1 DC    BL1'00000000'           Flags field, currently undefined 21470001
         DC    XL1'00'                 Reserved                         21480001
IOBEERPM DC    BL1'00000000'           Mask indicating the functions    21490014
*                                      the ERP is allowed to perform.   21500001
IOBEPMSG EQU   X'80'                   The user allows basic ERP        21510001
*                                      recovery plus the issuance of    21520001
*                                      permanent error messages that    21530001
*                                      do not require interaction with  21540001
*                                      the system or an operator.       21550001
IOBEUPTR DS    0AL4                    Pointer definition of the user   21560001
*                                      reserved field.                  21570001
IOBEUSER DS    CL4                     Character field reserved for the 21580001
*                                      user's needs.                    21590001
IOBEIEDB DC    A(IEDB)                 Address of an I/O Error Data     21600001
*                                      Block (IOSDIEDB).                21610001
         DC    32X'00'                 Reserved.                        21620001
*                                                                       21630001
*                                                                       21640001
*                                                                       21650001
IEDB     DS    0F                      INPUT/OUTPUT ERROR DATA BLOCK    21660001
IEDBID   DC    C'IEDB'                 Eye catcher.  Must be IEDB.      21670001
IEDBVERS DC    X'01'                   Version number.                  21680004
IEDBFLG1 DC    BL1'00000000'           Flags field.                     21690001
IEDBBDSN EQU   X'80'                   The sense data was determined to 21700001
*                                      be invalid and contains '10FE'x. 21710001
IEDBCOD  DS    CL1                     I/O completion code field.  This 21720003
*                                      is the original completion code  21730001
*                                      prior to EXCP changing it.       21740001
         DC    XL1'00'                 Reserved.                        21750001
IEDBSNS  DS    0CL32                   Sense data.                      21760001
IEDBSN00 DS    CL1                     Sense byte 0.                    21770001
IEDBSN01 DS    CL1                     Sense byte 1.                    21780001
IEDBSN02 DS    CL1                     Sense byte 2.                    21790001
IEDBSN03 DS    CL1                     Sense byte 3.                    21800001
IEDBSN04 DS    CL1                     Sense byte 4.                    21810001
IEDBSN05 DS    CL1                     Sense byte 5.                    21820001
IEDBSN06 DS    CL1                     Sense byte 6.                    21830001
IEDBSN07 DS    CL1                     Sense byte 7.                    21840001
IEDBSN08 DS    CL1                     Sense byte 8.                    21850001
IEDBSN09 DS    CL1                     Sense byte 9.                    21860001
IEDBSN10 DS    CL1                     Sense byte 10.                   21870001
IEDBSN11 DS    CL1                     Sense byte 11.                   21880001
IEDBSN12 DS    CL1                     Sense byte 12.                   21890001
IEDBSN13 DS    CL1                     Sense byte 13.                   21900001
IEDBSN14 DS    CL1                     Sense byte 14.                   21910001
IEDBSN15 DS    CL1                     Sense byte 15.                   21920001
IEDBSN16 DS    CL1                     Sense byte 16.                   21930001
IEDBSN17 DS    CL1                     Sense byte 17.                   21940001
IEDBSN18 DS    CL1                     Sense byte 18.                   21950001
IEDBSN19 DS    CL1                     Sense byte 19.                   21960001
IEDBSN20 DS    CL1                     Sense byte 20.                   21970001
IEDBSN21 DS    CL1                     Sense byte 21.                   21980001
IEDBSN22 DS    CL1                     Sense byte 22.                   21990001
IEDBSN23 DS    CL1                     Sense byte 23.                   22000001
IEDBSN24 DS    CL1                     Sense byte 24.                   22010001
IEDBSN25 DS    CL1                     Sense byte 25.                   22020001
IEDBSN26 DS    CL1                     Sense byte 26.                   22030001
IEDBSN27 DS    CL1                     Sense byte 27.                   22040001
IEDBSN28 DS    CL1                     Sense byte 28.                   22050001
IEDBSN29 DS    CL1                     Sense byte 29.                   22060001
IEDBSN30 DS    CL1                     Sense byte 30.                   22070001
IEDBSN31 DS    CL1                     Sense byte 31.                   22080001
         DC    8X'00'                  Reserved.                        22090001
*                                                                       22100001
*                                                                       22110001
*                                                                       22120001
CD       EQU   X'80'                   CHAIN-DATA                       22130000
CC       EQU   X'40'                   CHAIN-COMMAND                    22140000
SLI      EQU   X'20'                   SUPPRESS-LENGTH-INDICATION       22150000
SKIP     EQU   X'10'                   SKIP                             22160000
PCI      EQU   X'08'                   PROGRAM-CONTROLLED-INTERRUPTION  22170000
IDA      EQU   X'04'                   INDIRECT-DATA-ADDRESS            22180000
S        EQU   X'04'                   SUSPEND                          22190000
*                                                                       22200000
CCNOP    EQU   X'03'                   NO OPERATION                     22210000
CCREAD   EQU   X'02'                   READ                             22220000
CCBSPF   EQU   X'2F'                   BACKSPACE FILE                   22230000
CCFSPF   EQU   X'3F'                   FORWARD SPACE FILE               22240000
CCBSPB   EQU   X'27'                   BACKSPACE BLOCK                  22250000
CCFSPB   EQU   X'37'                   FORWARD SPACE BLOCK              22260000
CCRWD    EQU   X'07'                   REWIND                           22270000
CCSNS    EQU   X'04'                   SENSE                            22280000
*                                                                       22290000
CCWNOP   CCW   X'03',*,CC+SLI,1        NOP                              22300000
CCWBSPF  CCW   X'2F',*,CC+SLI,1        BACKSPACE FILE                   22310000
         CCW   X'03',*,SLI,1           NOP                              22320000
CCWFSPF  CCW   X'3F',*,CC+SLI,1        FOREWARD SPACE FILE              22330000
         CCW   X'03',*,SLI,1           NOP                              22340000
CCWBSPB  CCW   X'27',*,CC+SLI,1        BACKSPACE BLOCK                  22350000
         CCW   X'03',*,SLI,1           NOP                              22360000
CCWFSPB  CCW   X'37',*,CC+SLI,1        FOREWARD SPACE BLOCK             22370000
         CCW   X'03',*,SLI,1           NOP                              22380000
CCWRREAD CCW   X'27',*,CC+SLI,1        BACKSPACE BLOCK                  22390000
         CCW   X'22',BLKID,CC+SLI,8    Read Block ID                    22391014
         CCW   X'02',*,SLI,1           READ                             22400000
CCWREAD  CCW   X'02',*,SLI,1           READ                             22410000
CCWRWD   CCW   X'07',*,CC+SLI,1        REWIND                           22420000
         CCW   X'03',*,SLI,1           NOP                              22430000
CCWUNL   CCW   X'0F',*,CC+SLI,1        REWIND UNLOAD                    22440000
         CCW   X'04',SENSE,SLI,32      SENSE                            22450000
CCWSNS   CCW   X'04',SENSE,SLI,32      SENSE                            22460000
CCWRBID  CCW   X'22',BLKID,SLI,8       Read Block ID                    22470000
*                                                                       22480000
BLKID    DS    CL8                                                      22490000
SENSE    DS    XL32                                                     22500000
*                                                                       22510000
*                                                                       22520000
*                                                                       22530000
EXLST    DS    0H                                                       22540000
         DC    AL1(X'07'),VL3(JFCBA)                                    22550000
         DC    AL1(X'80'+X'11'),AL3(ABENDXIT)                           22560000
*                                                                       22570000
OUTXLST  DS    0H                                                       22580000
         DC    AL1(X'80'+X'05'),AL3(SETBLK)                             22590000
*                                                                       22600000
SETBLK   DS    0H                                                       22610000
         USING IHADCB,1                                                 22620000
         LH    3,DCBBLKSI              IS IT SET                        22630000
         LTR   3,3                     BLKSIZE SPECIFIED ?              22640000
         BZ    SBLK10                  NO ...                           22650000
         SR    2,2                                                      22660000
         LH    4,DCBLRECL                                               22670000
         D     2,4                                                      22680000
         LTR   2,2                     BLKSIZE IS MULTIPLE OF LRECL ?   22690000
         BZR   14                      YES ...                          22700000
SBLK10   DS    0H                                                       22710000
         LA    3,62                    SET BLOCKING FACTOR              22720000
         MH    3,DCBLRECL              GET BLKSIZE                      22730000
         STH   3,DCBBLKSI              SET BLKSIZE                      22740000
         BR    14                      AND  RETURN                      22750000
*                                                                       22760000
ABENDXIT DS    0H                                                       22770000
         USING ABXITL,1                                                 22780000
         CLC   ABXABEND,=X'013018'                                      22790000
         BNE   ABX090                                                   22800000
         MVI   ABXMASK,4               IGNORE ABEND                     22810000
         BR    14                                                       22820000
ABX090   DS    0H                                                       22830000
         MVI   ABXMASK,8               DELAY ABEND                      22840000
         BR    14                                                       22850000
         DROP  ,                                                        22860000
         EJECT                                                          22870000
*---------------------------------------------------------------------* 22880000
*                                                                       22890000
*---------------------------------------------------------------------* 22900000
LSA      DC    18F'0'                                                   22910000
EXTANSW  DS    0A                                                       22920000
COMM     DS    A                                                        22930000
TSO      DS    A                                                        22940000
ABUFFER  DS    2A                                                       22950000
WTORECB  DS    F                                                        22960000
ECB      DS    F                                                        22970000
*                                                                       22980000
XCNID    DS    CL4                     4 byte console id                22990000
*                                                                       23000000
UNIT     DS    CL3                                                      23010000
VOLSER   DS    CL6                                                      23020000
*                                                                       23030000
TDEVTYPE DS    0F                                                       23040000
TPMODEL  DS    C  UCBTBYT1             MAGNETIC TAPE MODEL BITS         23050000
TPOPTNS  DS    C  UCBTBYT2             MAGNETIC TAPE OPTIONS            23060000
DEVCLASS DS    C  UCBTBYT3             DEVICE CLASS BYTE (X'80' = TAPE) 23070000
TPUNIT   DS    C  UCBTBYT4             MAGNETIC CLASS DEVICE UNITS CODE 23080000
TBLKSIZ  DS    F                       MAXIMUM BLOCK SIZE               23090000
*                                                                       23100000
SCIBDEL  WTO   'DTL    Start CIB not freed  RC=''........''',MF=L       23110000
CIBDEL   WTO   'DTL    CIB not freed  RC=''........''',MF=L             23120000
BADVERB  WTO   'DTL    Unknown command verb x''..''',MF=L               23130000
*                                                                       23140000
MYFLAG   DC    X'00'                                                    23150000
TPG      EQU   X'80'                                                    23160000
NOMOUNT  EQU   X'40'                   simulate tape io                 23170000
DEBUG    EQU   X'20'                                                    23180000
CMDSCAN  EQU   X'08'                   CMD SCAN INVOKED                 23190000
*                                                                       23200000
DTLFLG1  DC    X'00'                   LABEL FLAGS                      23210000
DTL1SL   EQU   X'80'                   IBM STANDARD LABELS              23220000
DTL1AL   EQU   X'40'                   ISO/ANSI/FIPS LABELS             23230000
DTL1UL   EQU   X'20'                   USER HEADER OR TRAILER LABELS    23240000
DTL1NSL  EQU   X'10'                   NONSTANDARD LABELS               23250000
DTL1NL   EQU   X'08'                   NO LABELS                        23260000
DTL1LTM  EQU   X'04'                   LEADING TAPEMARK                 23270000
*                                                                       23280000
DTLFLG2  DC    X'00'                                                    23290000
DTL2PIO  EQU   X'80'                   PERMANENT IO ERROR               23300000
DTL2EOV  EQU   X'40'                   LOGICAL END OF VOLUME REACHED    23310000
DTL2TM   EQU   X'20'                   TAPEMARK DETECTED                23320000
DTL2HDR1 EQU   X'08'                   HDR1 LABEL READ                  23330000
DTL2ATM  EQU   X'02'                   POSITIONED AFTER TM              23340000
DTL2BTM  EQU   X'01'                   POSITIONED BEFORE TM             23350000
*                                                                       23360000
DTLFLG3  DC    X'00'                                                    23370000
DTL3WTOC EQU   X'80'                   WTO TYPE C ISSUED                23380000
DTL3RSET EQU   X'40'                   RESET COUNTER                    23390000
*                                                                       23400000
DTLFLG4  DC    X'00'                                                    23410000
DTL4NTP  EQU   X'80'                   Simulate Tape EXCP processing    23420000
*                                                                       23430000
DTLFLG5  DC    X'00'                   ANALYSE FLAGS                    23440005
DTL5RBID EQU   X'80'                   Read Block Id requested          23460005
*                                                                       23470005
CDLFLG1  DS    X                       DISPLAY LABEL FLAGS              23480000
CDL1DTL  EQU   X'80'                   DETAIL INFO REQUESTED            23490000
CDL1SUM  EQU   X'40'                   SUMMARY INFO REQUESTED           23500000
*                                                                       23510000
CDLRNG1  DS    F                       LABEL RANGE 1                    23520000
CDLRNG2  DS    F                       LABEL RANGE 2                    23530000
*                                                                       23540000
FFLAG    DS    X                                                        23550000
FFLHEX   EQU   X'80'                                                    23560000
FFLFORM  EQU   X'40'                                                    23570000
*                                                                       23580000
HDR1CT   DC    F'0'                                                     23590000
HDR2CT   DC    F'0'                                                     23600000
UHLXCT   DC    F'0'                                                     23610000
EOF1CT   DC    F'0'                                                     23620000
EOF2CT   DC    F'0'                                                     23630000
EOV1CT   DC    F'0'                                                     23640000
EOV2CT   DC    F'0'                                                     23650000
UTLXCT   DC    F'0'                                                     23660000
*                                                                       23670000
CONNECT  DS    F                       4 byte message id of prev WTO    23680000
PROMPT   DC    C'DTL READY'                                             23690000
*                                                                       23700000
CBUF     DS    0H                      COMMAND BUFFER                   23710000
CBUFL    DS    H                       LENGTH                           23720000
CBUFO    DS    H                       OFFSET                           23730000
CBUFDAT  DS    CL128                                                    23740000
*                                                                       23750000
PPL      DS    0A                      PARSE PARAMETER BLOCK            23760000
PPLUPT   DC    A(UPT)                                                   23770000
PPLECT   DC    A(ECT)                                                   23780000
PPLECB   DC    A(CPECB)                                                 23790000
PPLPCL   DS    A                       PARSE CONTROL LIST               23800000
PPLANS   DC    A(ANS)                                                   23810000
PPLCBUF  DC    A(CBUF)                                                  23820000
PPLUWA   DC    A(0)                                                     23830000
*                                                                       23840000
CPECB    DC    F'0'                                                     23850000
ANS      DC    F'0'                    PARSE ANSWER AREA                23860000
*                                                                       23870000
CSPL     DS    0F                      COMMAND SCAN PARAMETER LIST      23880000
         DC    A(UPT)                  A(UPT)                           23890000
         DC    A(ECT)                  A(ECT)                           23900000
         DC    A(CPECB)                                                 23910000
         DC    A(CSPFLG)                                                23920000
         DC    A(CSOA)                                                  23930000
         DC    A(CBUF)                                                  23940000
*                                                                       23950000
CSOA     DS    0F                      COMMAND SCAN OUTPUT AREA         23960000
CSOACNM  DS    A                       COMMAND NAME                     23970000
CSOALNM  DS    H                       COMMAND NAME LENGTH              23980000
CSOAFLG  DS    X                       FLAG FIELD                       23990000
CSOAVWP  EQU   X'80'    VALID WITH PARAMETERS                           24000000
CSOAVNP  EQU   X'40'    VALID NO   PARAMS                               24010000
CSOAQM   EQU   X'20'    QUESTION MARK                                   24020000
CSOANOC  EQU   X'10'    NO COMMAND                                      24030000
CSOABAD  EQU   X'08'    BAD CMD NAME                                    24040000
CSOAEXEC EQU   X'04'    IMPLICIT EXEC COMMAND NAME                      24050000
         DS    X                       RESERVED                         24060000
*                                                                       24070000
CSPFLG   DC    F'0'                    SYNTAX CHECK THE COMMAND NAME    24080000
*                                                                       24090000
UPT      DS    0F                      USER PROFILE TABLE               24100000
         DS    H                                                        24110000
         DC    CL10' '                 UPTUSER                          24120000
         DC    X'41'                   UPTSWS                           24130000
         DC    X'00'                   UPTCDEL                          24140000
         DC    X'00'                   UPTLDEL                          24150000
         DC    X'00'                                                    24160000
         DC    CL7' '                  UPTPREFX                         24170000
         DC    X'00'                   UPTPREFL                         24180000
*                                                                       24190000
ECT      DS    0F                      ENVIRONMENT CONTROL TABLE        24200000
         DC    X'00'                   ECTRCDF                          24210000
         DC    A(IOWA)                 ECTIOWA                          24220000
         DC    AL3(0)                  ECTRTCD                          24230000
         DC    X'00'                   ECTMSGF                          24240000
         DC    AL3(0)                  ECTSMSG                          24250000
ECTPCMD  DC    CL8'DTL'                ECTPCMD                          24260000
ECTSCMD  DC    CL8' '                  ECTSCMD                          24270000
         DC    X'00'                   ECTSWS                           24280000
         DC    AL3(0)                  ECTDDNUM                         24290000
         DC    A(0)                    ECTUSER                          24300000
         DC    A(0)                    ECTBKPB                          24310000
         DC    X'84'                   ECTSWS2                          24320000
         DC    X'00'                   ECTSWS22                         24330000
         DS    CL2                                                      24340000
         DC    A(0)                    ECTHELP                          24350000
         DS    A                                                        24360000
         DS    A                                                        24370000
*                                                                       24380000
IOWA     DS    0F                                                       24390000
         DC    A(TOPSTCK)                                               24400000
         DC    A(BOTSTCK)                                               24410000
TOPSTCK  DS    0H                                                       24420000
BOTSTCK  EQU   TOPSTCK                                                  24430000
         DC    X'00400000'                                              24440000
         DC    X'00000000'                                              24450000
         DC    X'80000000'                                              24460000
         DC    X'00800000'                                              24470000
         DC    XL128'00'                                                24480000
*                                                                       24490000
D        DS    D                                                        24500000
LRECL    DS    H                                                        24510000
BLANK    DC    C' '                                                     24520000
*                                                                       24530000
$$HEX    DS    PL16                                                     24540000
$$HEXR   DS    F                                                        24550000
*                                                                       24560000
IOAREA   DS    0CL132                                                   24570000
IOASA    DS    C                                                        24580000
ASAPGE   EQU   C'1'                                                     24590000
ASASK1   EQU   C' '                                                     24600000
ASASK2   EQU   C'0'                                                     24610000
ASASK3   EQU   C'-'                                                     24620000
ASANSK   EQU   C'+'                                                     24630000
IODATA   DS    CL131                                                    24640000
*                                                                       24650000
WTOL     WTO   'DTL                                                    X24660000
                                                                       X24670000
                        ',MF=L                                          24680000
*                                                                       24690000
WSKIP    DC    C' '                                                     24700000
*                                                                       24710000
UNLMSG1  DC    C'       Unload completed for Tape ______ on Unit ___'   24720000
UNLMSG2  DC    C'       DTL is now terminating'                         24730000
RWDMSG   DC    C'       Rewind completed for Tape ______ on Unit ___'   24740000
BSPFMSG  DC    C'       Backspace File completed'                       24750000
FSPFMSG  DC    C'       Foreward Space File completed'                  24760000
BSPBTM   DC    C'       Tapemark sensed during Backspace Block'         24770000
BSPBMSG  DC    C'       Backspace Block completed'                      24780000
FSPBTM   DC    C'       Tapemark sensed during Foreward Space Block'    24790000
FSPBMSG  DC    C'       Foreward Space Block completed'                 24800000
TPP1     DC    C'       Tape ______ is now positioned at'               24810000
TPP2NL   DC    C'       Data Set Sequence: _      Block: _          '   24820000
TPP2SL   DC    C'       Label: _      ____        Block: _          '   24830000
REATMDT  DC    C'TM     Tapemark sensed after Block: _          '       24840000
REAINFO  DC    C'BLK    Block: _            Length: _       xxxxxxxx xxX24850000
               xxxxxx'                                                  24860000
WSLTAPE  DC    C'       Standard Label Tape mounted on Unit ___'        24870000
WVOL101  DC    C'VOL1   Volume Serial Number: ______'                   24880000
WVOL102  DC    C'       Owner Name and Address Code: __________    '    24890000
WNLTAPE  DC    C'       Unlabeled Tape mounted on Unit ___'             24900000
WNLRECL  DC    C'       Record Length: _      '                         24910000
WNLLTMK  DC    C'       Leading Tapemark sensed'                        24920000
WALTAPE  DC    C'       ISO/ANSI Label Tape mounted on Unit ___'        24930000
BADREQ   DC    C'       Invalid request'                                24940000
WBADNL   DC    C'       Command not supported for unlabeled tapes'      24950000
WHDR101  DC    C'HDR1   Data Set Identifier: _________________'         24960000
WHDR102  DC    C'       Data Set Serial Number: ______   Volume SequencX24970000
               e Number: ____'                                          24980000
WHDR103  DC    C'       Data Set Sequence Number: ____'                 24990000
WHDR104  DC    C'       Generation Number: ____   Version Number: __'   25000000
WHDR105  DC    C'       Creation Date: ____.___   Expiration Date: ____X25010000
               .___'                                                    25020000
WHDR106  DC    C'       Data Set Security: _   Block Count: ______'     25030000
WHDR107  DC    C'       System Code: _____________'                     25040000
WUHLX01  DC    C'UHLx   User Header/Trailer Label detected'             25050000
WLEOV    DC    C'   Logical End of Volume reached'                      25060000
WSUM01   DC    C'   Label summary'                                      25070000
WSUM02   DC    C'       HDR1: _       HDR2: _       UHLx: _      '      25080000
WSUM03   DC    C'       EOF1: _       EOF2: _       UTLx: _      '      25090000
WSUM04   DC    C'       EOV1: _       EOV2: _      '                    25100000
WHDR201  DC    C'HDR2   Record Format: ___  Block Length: _____  RecordX25110000
                Length: _____'                                          25120000
WHDR202  DC    C'       Tape Densitiy: _'                               25130000
WHDR203  DC    C'       Data Set Position: _'                           25140000
WHDR204  DC    C'       Job/Job Step Identification: ________/________' 25150000
WHDR205  DC    C'       Tape Recording Technique: __'                   25160000
WHDR206  DC    C'       Checkpoint Data Set Identifier: _'              25170000
WUTLX01  DC    C'UTLx   User Trailer Label detected'                    25180000
*                                                                       25190000
RQCOUNT  DS    F                                                        25200000
RQSKIP   DS    F                                                        25210000
*                                                                       25220000
CNTBLK   DS    F                       CURRENT BLOCK COUNTER            25230000
CNTSL    DS    F                       LABEL NUMBER IF LABEL=(.,SL)     25240000
CNTNL    DS    F                       LABEL NUMBER IF LABEL=(.,NL)     25250000
*                                                                       25260000
         LTORG                                                          25270000
*                                                                       25280000
H01 TEXT 'Command Overview'                                             25290000
H02 TEXT 'Basic Commands'                                               25300000
H03 TEXT '   REWind               Rewind tape to load point'            25310000
H04 TEXT '   Read                 Read next block from tape'            25320000
H05 TEXT '       Skip(...)          start reading after ... blocks'     25330000
H06 TEXT '       Count(...)         read ... blocks'                    25340000
H07 TEXT '   REREAD / RRead'                                            25350000
H08 TEXT '   BSPB Count(...)      Backspace block'                      25360000
H09 TEXT '   FSPB Count(...)      Forward space block'                  25370000
H10 TEXT '   BSPF Count(...)      Backspace file'                       25380000
H11 TEXT '   FSPF count(...)      Forward space file'                   25390000
H12 TEXT ' '                                                            25400000
H13 TEXT 'Extended Commands'                                            25410000
H14 TEXT '   Display Volume       Formated display of volume header'    25420000
H15 TEXT '   Display Label        Formated display of label header'     25430000
H16 TEXT '       ...                label number to display'            25440000
H17 TEXT '       summary/detail'                                        25450000
H18 TEXT ' '                                                            25460000
H19 TEXT 'Miscellaneous Commands'                                       25470000
H20 TEXT '   ANALYSE              Analyse tape files'                   25480018
H21 TEXT '   MOUNT                Mount tape, if started with NOMOUNT'  25481018
H22 TEXT '   UNLoad / U           Unload tape'                          25490018
H23 TEXT '   END / STOP / QUIT    Terminate DTL processing'             25500018
*                                                                       25510000
PCLDISP  IKJPARM DSECT=PDLDISP                                          25520000
REQUEST  IKJKEYWD                                                       25530000
         IKJNAME 'VOLUME'                                               25540000
         IKJNAME 'LABEL',SUBFLD=LABSF                                   25550000
*                                                                       25560000
LABSF    IKJSUBF                                                        25570000
LABV     IKJIDENT 'LABEL NUMBER',INTEG,RANGE,DEFAULT='1:32767'          25580000
DTLKWD   IKJKEYWD                                                       25590000
         IKJNAME 'DETAIL'                                               25600000
SUMKWD   IKJKEYWD                                                       25610000
         IKJNAME 'SUMMARY'                                              25620000
         IKJENDP                                                        25630000
*                                                                       25640000
PCLREAD  IKJPARM DSECT=PDLREAD                                          25650000
RSKKWD   IKJKEYWD DEFAULT='SKIP'                                        25660000
         IKJNAME 'SKIP',SUBFLD=RSKSF                                    25670000
RCTKWD   IKJKEYWD DEFAULT='COUNT'                                       25680000
         IKJNAME 'COUNT',SUBFLD=RCTSF                                   25690000
RSKSF    IKJSUBF                                                        25700000
RSKV     IKJIDENT 'SKIP NUMBER',INTEG,DEFAULT='0'                       25710000
RCTSF    IKJSUBF                                                        25720000
RCTV     IKJIDENT 'COUNT NUMBER',INTEG,DEFAULT='1'                      25730000
         IKJENDP                                                        25740000
*                                                                       25750000
PCLCNT   IKJPARM DSECT=PDLCNT                                           25760000
CNTKWD   IKJKEYWD DEFAULT='COUNT'                                       25770000
         IKJNAME 'COUNT',SUBFLD=CNTSF                                   25780000
CNTSF    IKJSUBF                                                        25790000
CNTV     IKJIDENT 'COUNT NUMBER',INTEG,DEFAULT='1'                      25800000
         IKJENDP                                                        25810000
*                                                                       25820000
TAPE     DCB   DDNAME=IEFRDER,MACRF=(E),REPOS=N,                       X25830000
               DSORG=PS,EXLST=EXLST,                                   X25840000
               RECFM=U,BUFNO=20,                                       X25850000
               DEVD=TA                                                  25860000
*                                                                       25870000
SYSPRINT DCB   DDNAME=SYSPRINT,DSORG=PS,MACRF=(PM),                    X25880000
               EXLST=OUTXLST,RECFM=FBA,LRECL=132                        25890000
*                                                                       25900000
JFCBA    CSECT                                                          25910000
         DS    0F,176C                                                  25920000
*                                                                       25930000
CAPS     CSECT                                                          25940000
*                0123456789ABCDEF                                       25950000
         DC    C'                '     X'00'                            25960000
         DC    C'                '     X'10'                            25970000
         DC    C'                '     X'20'                            25980000
         DC    C'                '     X'30'                            25990000
         DC    C'           .<(+!'     X'40'                            26000000
         DC    C'&&          $*);^'    X'50'                            26010000
         DC    C'-/        ,%_>?'     X'60'                            26020000
         DC    C'          :#õ ="'     X'70'                            26030000
         DC    C' ABCDEFGHI      '     X'80'                            26040000
         DC    C' JKLMNOPQR      '     X'90'                            26050000
         DC    C'á.STUVWXYZ      '     X'A0'                            26060000
         DC    C'                '     X'B0'                            26070000
         DC    C'ABCDEFGHI      '     X'C0'                            26080000
         DC    C'JKLMNOPQR      '     X'D0'                            26090000
         DC    C'  STUVWXYZ      '     X'E0'                            26100000
         DC    C'0123456789      '     X'F0'                            26110000
*                                                                       26120000
NONDISPL CSECT                                                          26130000
         DC    C'................'     X'00'                            26140000
         DC    C'................'     X'10'                            26150000
         DC    C'................'     X'20'                            26160000
         DC    C'................'     X'30'                            26170000
         DC    C' ..........<(+!'     X'40'                            26180000
         DC    C'&&..........$*);^'    X'50'                            26190000
         DC    C'-/........,%_>?'     X'60'                            26200000
         DC    C'..........:#õ''="'    X'70'                            26210000
         DC    C'.abcdefghi......'     X'80'                            26220000
         DC    C'.jklmnopqr......'     X'90'                            26230000
         DC    C'á.stuvwxyz......'     X'A0'                            26240000
         DC    C'................'     X'B0'                            26250000
         DC    C'ABCDEFGHI......'     X'C0'                            26260000
         DC    C'JKLMNOPQR......'     X'D0'                            26270000
         DC    C'.STUVWXYZ......'     X'E0'                            26280000
         DC    C'0123456789......'     X'F0'                            26290000
*                                                                       26300000
HEX      CSECT                                                          26310000
         DC    C'................'                                      26320000
         DC    C'................'                                      26330000
         DC    C'................'                                      26340000
         DC    C'................'                                      26350000
         DC    C' ...............'                                      26360000
         DC    C'................'                                      26370000
         DC    C'................'                                      26380000
         DC    C'................'                                      26390000
         DC    C'................'                                      26400000
         DC    C'................'                                      26410000
         DC    C'................'                                      26420000
         DC    C'................'                                      26430000
         DC    C'................'                                      26440000
         DC    C'................'                                      26450000
         DC    C'................'                                      26460000
         DC    C'0123456789ABCDEF'                                      26470000
*                                                                       26480000
LABEL    DSECT                                                          26490000
BUFFER   DS    0C                                                       26500000
SLID     DS    0CL4                                                     26510000
SLLID    DS    CL3                     LABEL IDENTIFIER                 26520000
SLLNUM   DS    C                       LABEL NUMBER                     26530000
*                                                                       26540000
         ORG   LABEL                                                    26550000
V1ID     DC    C'VOL'                                                   26560000
V1NUM    DC    C'1'                                                     26570000
V1SER    DS    CL6                                                      26580000
         DS    CL1                     RESERVED                         26590000
         DS    CL10                    VTOC (DASD ONLY)                 26600000
         DS    CL20                    RESERVED                         26610000
V1OWN    DS    CL10                    OWNER NAME AND ADDRESS CODE      26620000
         DS    CL29                    RESERVED                         26630000
*                                                                       26640000
         ORG   LABEL                                                    26650000
AV1ID    DC    C'VOL'                                                   26660000
AV1NUM   DC    C'1'                                                     26670000
AV1SER   DS    CL6                                                      26680000
AV1ACC   DS    CL1                     ACCESSIBILITY                    26690000
         DS    CL26                    RESERVED                         26700000
AV1OWN   DS    CL14                    OWNER NAME AND ADDRESS CODE      26710000
         DS    CL28                    RESERVED                         26720000
AV1LSL   DS    C                       LABEL STANDARD LEVEL             26730000
*                                                                       26740000
         ORG   LABEL                                                    26750000
H1ID     DC    C'HDR' C'EOV' C'EOF'                                     26760000
H1NUM    DC    C'1'                                                     26770000
H1DSID   DS    CL17                    DATA SET IDENTIFIER              26780000
H1DSSN   DS    CL6                     DATA SET SERIAL NUMBER           26790000
H1VSQN   DS    CL4                     VOLUME SEQUENCE NUMBER           26800000
H1DSQN   DS    CL4                     DATA SET SEQUENCE NUMBER         26810000
H1GNUM   DS    CL4                     GENERATION NUMBER                26820000
H1VNUM   DS    CL2                     VERSION NUMBER                   26830000
H1CREDT  DS    CL6                     CREATION DATE                    26840000
H1EXPDT  DS    CL6                     EXPIRATION DATE                  26850000
H1DSSEC  DS    CL1                     DATA SET SECURITY                26860000
H1BLKCT  DS    CL6                     BLOCK COUNT                      26870000
H1SYSCD  DS    CL13                    SYSTEM CODE                      26880000
         DS    CL7                     RESERVED                         26890000
*                                                                       26900000
         ORG   LABEL                                                    26910000
H2ID     DC    C'HDR' C'EOV' C'EOF'                                     26920000
H2NUM    DC    C'2'                                                     26930000
H2RECFM  DS    CL1                     RECORD FORMAT                    26940000
H2BLKLEN DS    CL5                     BLOCK LENGTH                     26950000
H2RECLEN DS    CL5                     RECORD LENGTH                    26960000
H2DEN    DS    CL1                     TAPE DENSITY                     26970000
H2DSPOS  DS    CL1                     DATA SET POSITION                26980000
H2JOB    DS    CL17                    JOB/JOB STEP IDENTIFIER          26990000
H2TRTCH  DS    CL2                     TAPE RECORDING TECHNIQUE         27000000
H2CTLCH  DS    CL1                     CONTROL CHARACTER                27010000
         DS    CL1                     RESERVED                         27020000
H2BLKATT DS    CL1                     BLOCK ATTRIBUTE                  27030000
         DS    CL8                     RESERVED                         27040000
H2CKPTID DS    CL1                     CHECKPOINT DATA SET IDENTIFIER   27050000
         DS    CL32                    RESERVED                         27060000
*                                                                       27070000
         ORG   LABEL                                                    27080000
UXID     DC    C'UHL' C'UTL'                                            27090000
UXNUM    DC    C'1' C'2'                                                27100000
         DS    CL76                    USER SPECIFIED                   27110000
*                                                                       27120000
ABXITL   DSECT                                                          27130000
ABXABEND DS    XL3                     SYSTEM COMPLETION CODE,RC        27140000
ABXMASK  DS    X                       OPTION MASK                      27150000
ABXRECOK EQU   X'08'                   OK TO RECOVER                    27160000
ABXIGNOK EQU   X'04'                   OK TO IGNORE                     27170000
ABXDLYOK EQU   X'02'                   OK TO DELAY                      27180000
ABXDCBAD DS    A                       A(DCB)                           27190000
ABXWKA   DS    A                       A(OPEN/CLOSE/EOV WORK AREA)      27200000
         DS    X                                                        27210000
ABXRWKA  DS    AL3                     A(OPEN/CLOSE/EOV WORK AREA)      27220000
*                                                                       27230000
*                                                                       27240000
*                                                                       27250000
         PRINT ON,NOGEN                                                 27260000
         CVT   DSECT=YES                                                27270000
         PRINT ON,GEN                                                   27280002
         DCBD  DEVD=TA,DSORG=PS                                         27290000
         DSECT                                                          27300000
         IEFJFCBN LIST=YES                                              27310000
         DSECT                                                          27320000
         IEZCOM                                                         27330000
         DSECT                                                          27340000
CIB      IEZCIB                                                         27350000
         IEZDEB LIST=YES                                                27360000
         IEFUCBOB PREFIX=YES,LIST=YES                                   27370000
         END   DTL                                                      27380000
