; Self-extracting .exe of the Windows e200 toolchain, written by "make win".
; It unpacks one folder and changes nothing else: no registry keys, no PATH
; entry and no administrator rights. Delete the folder to remove it.
;
;   makensis /DSTAGE=<tree> /DOUTFILE=<exe> /DVERSION=<version> e200_win.nsi
;
; The .exe takes /S to unpack without a window, and /D=<folder> as the last
; argument, unquoted, to choose the folder.
Unicode true
SetCompressor /SOLID lzma
Name "e200 toolchain ${VERSION}"
OutFile "${OUTFILE}"
InstallDir "C:\e200-toolchain"
RequestExecutionLevel user
; A file that cannot be written stops the extraction with a non-zero exit code.
AllowSkipFiles off
ShowInstDetails nevershow

Page directory
Page instfiles

Section
  SetOutPath "$INSTDIR"
  File /r "${STAGE}\*.*"
SectionEnd
