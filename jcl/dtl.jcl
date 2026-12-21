//DTL      PROC V=,UNIT=3480                                            00010003
//*                                                                     00020003
//*        START DTL.D,devicename,volser                                00030003
//*                                                                     00031003
//IEFPROC  EXEC PGM=DTL&V                                               00032003
//IEFRDER  DD UNIT=(&UNIT,,DEFER),LABEL=(1,BLP,EXPDT=98000)             00033003
//SYSPRINT DD SYSOUT=*                                                  00034003
//SYSUDUMP DD SYSOUT=*                                                  00035003
