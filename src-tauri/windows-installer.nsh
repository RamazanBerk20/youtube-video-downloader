; Go on to the finish page when done, instead of waiting for one more "Next".
!macro NSIS_HOOK_POSTINSTALL
  SetAutoClose true
!macroend

; Started twice by mistake: the second copy closes, so no window is left behind.
!define MUI_CUSTOMFUNCTION_GUIINIT QuitIfSetupIsOpen
Function QuitIfSetupIsOpen
  System::Call 'kernel32::CreateMutexW(p 0, i 0, w "RamazanBerk20.YouTubeDownloader.Setup") p ?e'
  Pop $0
  ${If} $0 = 183 ; ERROR_ALREADY_EXISTS
    Quit
  ${EndIf}
FunctionEnd
