;=#
; 
; PORTABLEAPPS COMPILER 
; Developed by daemon.devin (daemon.devin@gmail.com)
;
; For support, visit the GitHub project:
; https://github.com/daemondevin/pac-man
; 
; SEGMENT
;   DriveLetter.nsh
;   This file sets variables according to the current drive letter and the drive letter from the previous launch.
; 

${SegmentFile}
${SegmentInit}
	${InsertMacroIfExists} Drive
	ReadINIStr $1 ${SETINI} ${APPNAME}Settings LastDrive
	${GetRoot} $EXEDIR $0
	${IfThen} $1 == "" ${|} StrCpy $1 $0 ${|}
	${SetEnvironmentVariable} PAL:Drive $0
	${SetEnvironmentVariable} PAC:Drive $0
	StrCpy $0 $0 1
	${SetEnvironmentVariable} PAL:DriveLetter $0
	${SetEnvironmentVariable} PAC:DriveLetter $0
	${SetEnvironmentVariable} PAL:LastDrive $1
	${SetEnvironmentVariable} PAC:LastDrive $1
	StrCpy $1 $1 1
	${SetEnvironmentVariable} PAL:LastDriveLetter $1
	${SetEnvironmentVariable} PAC:LastDriveLetter $1
!macroend

${SegmentPrePrimary}
	${InsertMacroIfExists} PreDrive
	ReadEnvStr $0 PAC:Drive
	WriteINIStr `${SETINI}` `${APPNAME}Settings` LastDrive `$0`
!macroend
