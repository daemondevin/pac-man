;=#
; 
; PORTABLEAPPS COMPILER 
; Developed by daemon.devin (daemon.devin@gmail.com)
;
; For support, visit the GitHub project:
; https://github.com/daemondevin/pac-man
; 
; SEGMENT
;   RegistryCleanup.nsh
;   This file allows support for cleaning up registry entries that are configured in the Launcher.ini file.
; 

!ifdef SEGMENTS_REGISTRY
${SegmentFile}
${SegmentPostPrimary}
	${InsertMacroIfExists} RegCleanup
	${If} $Registry == true
		StrCpy $R0 1
		${Do}
			ClearErrors
			${ReadLauncherConfig} $R1 RegistryCleanupIfEmpty $R0
			${IfThen} ${Errors} ${|} ${ExitDo} ${|}
			${ValidateRegistryKey} $R1
			${ParseLocations} $R1
			${registry::DeleteKeyEmpty} $R1 $R2
			IntOp $R0 $R0 + 1
		${Loop}
		StrCpy $R0 1
		${Do}
			ClearErrors
			${ReadLauncherConfig} $R1 RegistryCleanupForce $R0
			${IfThen} ${Errors} ${|} ${ExitDo} ${|}
			${ValidateRegistryKey} $R1
			${ParseLocations} $R1
			${registry::DeleteKey} $R1 $R2
			IntOp $R0 $R0 + 1
		${Loop}
	${EndIf}
!macroend
!endif