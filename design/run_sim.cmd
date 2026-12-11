@echo off
rem ---------------------------------------------------------------------------------
rem 
rem  Distributed under MIT Licence
rem    See https://github.com/house-of-abbey/scratch_vhdl/blob/main/LICENCE.
rem 
rem  J D Abbey & P A Abbey, 15 October 2022
rem 
rem ---------------------------------------------------------------------------------

title Running Modelsim

rem Batch file's directory where the source code is
set SRC=%~dp0
rem drop last character '\'
set SRC=%SRC:~0,-1%

if exist %SRC%\config.cmd (
  call %SRC%\config.cmd
) else (
  echo Configuration file 'config.cmd' not found. Copy and edit 'config.cmd.editme'.
  goto error
)

if not defined MODELSIMDIR (
  echo Variable 'MODELSIMDIR' not set.
  goto error
)
if not defined COMPILEDIR (
  echo Variable 'COMPILEDIR' not set.
  goto error
)

if not exist "%MODELSIMDIR%\" (
  echo Directory '%MODELSIMDIR%' not found.
  goto error
)
if not exist "%COMPILEDIR%\" (
  echo Directory '%COMPILEDIR%' not found.
  goto error
)

set MODELSIMBIN=%MODELSIMDIR%\modelsim_ase\win32aloem

rem Allow a shortcut to define a command line parameter with a path to a logo file to be placed in the GUI for branding.
if not "%~1" == "" (
  set SV_LOGO=%1
)

set "REG_KEY=HKEY_CURRENT_USER\Software\Model Technology Incorporated\ModelSim"

rem Window pane layout for STEM classes
set "NEW_DATA=vertical {{{{{.main_pane.library {-height 794 -hide 0 -minsize 50 -stretch always -width 957} 828 na {} .main_pane.structure {-height 448 -hide 0 -minsize 50 -stretch always -width 494} 762 na {} .main_pane.files {-height 600 -hide 1 -minsize 50 -stretch always -width 600} 0 na {} .main_pane.project {-height 600 -hide 1 -minsize 50 -stretch always -width 600} 0 na {} .main_pane.memory {-height 600 -hide 1 -minsize 50 -stretch always -width 600} 0 na {} .main_pane.fsmlist {-height 600 -hide 1 -minsize 50 -stretch always -width 600} 0 na {} .main_pane.powerstatelist {-height 600 -hide 1 -minsize 50 -stretch always -width 600} 0 na {} .main_pane.stackview {-height 600 -hide 1 -minsize 50 -stretch always -width 600} 0 na {} .main_pane.instance {-height 600 -hide 1 -minsize 50 -stretch always -width 600} 471 na {}} {-height 471 -hide 0 -minsize 50 -width 494} 494 na tabbed} {-height 471 -hide 0 -minsize 50 -width 494} 471 na paned {.main_pane.objects {-height 423 -hide 0 -minsize 50 -width 494} 494 na 1050x1041+506+259} {-height 423 -hide 0 -minsize 50 -width 494} 900 na paned} {-height 900 -hide 0 -minsize 50 -width 494} 494 na paned {{{.main_pane.process {-height 396 -hide 1 -minsize 50 -stretch always -width 362} 794 na {} .main_pane.locals {-height 600 -hide 1 -minsize 50 -stretch always -width 600} 0 na {} .main_pane.details {-height 600 -hide 1 -minsize 50 -stretch always -width 600} 794 na {}} {-height 794 -hide 1 -minsize 50 -stretch always -width 362} 748 na paned {.main_pane.wave {-height 641 -hide 0 -minsize 50 -stretch always -width 1420} 785 na 1920x877+-148+106 .main_pane.dataflow {-height 600 -hide 1 -minsize 50 -stretch always -width 600} 0 na {} .main_pane.list {-height 600 -hide 1 -minsize 50 -stretch always -width 600} 0 na {} .main_pane.memdata {-height 600 -hide 1 -minsize 50 -stretch always -width 600} 0 na {} .main_pane.fsmview {-height 600 -hide 1 -minsize 50 -stretch always -width 600} 0 na {} .main_pane.source {-height 600 -hide 1 -minsize 50 -stretch always -width 600} 0 na {} .main_pane.msgviewer {-height 600 -hide 1 -minsize 50 -stretch always -width 600} 0 na {} .main_pane.resanalysis {-height 600 -hide 1 -minsize 50 -stretch always -width 600} 0 na {} .main_pane.atv {-height 600 -hide 1 -minsize 50 -stretch always -width 600} 0 na {} .main_pane.tracker {-height 600 -hide 1 -minsize 50 -stretch always -width 600} 0 na {} .main_pane.browser {-height 600 -hide 1 -minsize 50 -stretch always -width 600} 0 na {} .main_pane.canalysis {-height 600 -hide 1 -minsize 50 -stretch always -width 600} 0 na {} .main_pane.uvmdetails {-height 600 -hide 1 -minsize 50 -stretch always -width 600} 0 na {} .main_pane.duranked {-height 600 -hide 1 -minsize 50 -stretch always -width 600} 0 na {} .main_pane.watch {-height 600 -hide 1 -minsize 50 -stretch always -width 600} 0 na {} .main_pane.ranked {-height 600 -hide 1 -minsize 50 -stretch always -width 600} 0 na {} .main_pane.calltree {-height 600 -hide 1 -minsize 50 -stretch always -width 600} 0 na {} .main_pane.structural {-height 600 -hide 1 -minsize 50 -stretch always -width 600} 0 na {} .main_pane.profiledetails {-height 600 -hide 1 -minsize 50 -stretch always -width 600} 0 na {} .main_pane.assertions {-height 600 -hide 1 -minsize 50 -stretch always -width 600} 0 na {} .main_pane.fcovers {-height 600 -hide 1 -minsize 50 -stretch always -width 600} 0 na {} .main_pane.covergroups {-height 600 -hide 1 -minsize 50 -stretch always -width 600} 0 na {} .main_pane.classtree {-height 600 -hide 1 -minsize 50 -stretch always -width 600} 0 na {} .main_pane.classgraph {-height 600 -hide 1 -minsize 50 -stretch always -width 600} 0 na {} .main_pane.trender {-height 600 -hide 1 -minsize 50 -stretch always -width 600} 0 na {} .main_pane.capacity {-height 600 -hide 1 -minsize 50 -stretch always -width 600} 0 na {} .main_pane.linecapacity {-height 600 -hide 1 -minsize 50 -stretch always -width 600} 641 na {}} {-height 641 -hide 0 -minsize 50 -stretch always -width 1420} 1420 na tabbed} {-height 641 -hide 0 -minsize 50 -stretch always -width 1420} 641 na paned {.main_pane.transcript {-height 253 -hide 0 -minsize 50 -stretch always -width 1420} 1420 na {}} {-height 253 -hide 0 -minsize 50 -stretch always -width 1420} 900 na tabbed} {-height 900 -hide 0 -minsize 50 -stretch always -width 1420} 1920 na paned} {-height 900 -hide 0 -minsize 200 -stretch always -width 1920} 900 na paned}"

set "REG_VAL=LayoutV5%%2ESTEM"

reg query "%REG_KEY%" /v "%REG_VAL%" >nul 2>&1
if %errorlevel% equ 0 (
    reg delete "%REG_KEY%" /v "%REG_VAL%" /f
    if %errorlevel% equ 0 (
        echo Successfully deleted %REG_KEY%\%REG_VAL%.
    ) else (
        echo Failed to delete registry value.
    )
)
reg add "%REG_KEY%" /v "%REG_VAL%" /t REG_SZ /d "%NEW_DATA%" /f
if %errorlevel% equ 0 (
    echo Successfully added %REG_KEY%\%REG_VAL%.
) else (
    echo Failed to add registry value.
)
rem reg query "%REG_KEY%" /v "%REG_VAL%"
rem pause

set "REG_VAL=LayoutV5%%2ESTEM%%2EC%%3A%%2FUsers%%2Fstem%%2FModelSim%%2Fprojects%%2Fbutton_leds"

reg query "%REG_KEY%" /v "%REG_VAL%" >nul 2>&1
if %errorlevel% equ 0 (
    reg delete "%REG_KEY%" /v "%REG_VAL%" /f
    if %errorlevel% equ 0 (
        echo Successfully deleted %REG_KEY%\%REG_VAL%.
    ) else (
        echo Failed to delete registry value.
    )
)
reg add "%REG_KEY%" /v "%REG_VAL%" /t REG_SZ /d "%NEW_DATA%" /f
if %errorlevel% equ 0 (
    echo Successfully added %REG_KEY%\%REG_VAL%.
) else (
    echo Failed to add registry value.
)
rem reg query "%REG_KEY%" /v "%REG_VAL%"
rem pause

set "NEW_DATA=1920x989+0+0"

set "REG_VAL=LayoutV5%%2Esz%%2ESTEM"

reg query "%REG_KEY%" /v "%REG_VAL%" >nul 2>&1
if %errorlevel% equ 0 (
    reg delete "%REG_KEY%" /v "%REG_VAL%" /f
    if %errorlevel% equ 0 (
        echo Successfully deleted %REG_KEY%\%REG_VAL%.
    ) else (
        echo Failed to delete registry value.
    )
)
reg add "%REG_KEY%" /v "%REG_VAL%" /t REG_SZ /d "%NEW_DATA%" /f
if %errorlevel% equ 0 (
    echo Successfully added %REG_KEY%\%REG_VAL%.
) else (
    echo Failed to add registry value.
)
rem reg query "%REG_KEY%" /v "%REG_VAL%"
rem pause

set "REG_VAL=LayoutV5%%2Esz%%2ESTEM%%2EC%%3A%%2FUsers%%2Fstem%%2FModelSim%%2Fprojects%%2Fbutton_leds"

reg query "%REG_KEY%" /v "%REG_VAL%" >nul 2>&1
if %errorlevel% equ 0 (
    reg delete "%REG_KEY%" /v "%REG_VAL%" /f
    if %errorlevel% equ 0 (
        echo Successfully deleted %REG_KEY%\%REG_VAL%.
    ) else (
        echo Failed to delete registry value.
    )
)
reg add "%REG_KEY%" /v "%REG_VAL%" /t REG_SZ /d "%NEW_DATA%" /f
if %errorlevel% equ 0 (
    echo Successfully added %REG_KEY%\%REG_VAL%.
) else (
    echo Failed to add registry value.
)
rem reg query "%REG_KEY%" /v "%REG_VAL%"
rem pause

set "NEW_DATA=NoDesign Simulate Coverage STEM"

set "REG_VAL=LayoutV5"

reg query "%REG_KEY%" /v "%REG_VAL%" >nul 2>&1
if %errorlevel% equ 0 (
    reg delete "%REG_KEY%" /v "%REG_VAL%" /f
    if %errorlevel% equ 0 (
        echo Successfully deleted %REG_KEY%\%REG_VAL%.
    ) else (
        echo Failed to delete registry value.
    )
)
reg add "%REG_KEY%" /v "%REG_VAL%" /t REG_SZ /d "%NEW_DATA%" /f
if %errorlevel% equ 0 (
    echo Successfully added %REG_KEY%\%REG_VAL%.
) else (
    echo Failed to add registry value.
)
rem reg query "%REG_KEY%" /v "%REG_VAL%"
rem pause

%MODELSIMBIN%\vsim -do "source {../TCL/start_sim.tcl}"
rem This file can be reported as in use by another process when it is not, so just clean it up.
del /f %COMPILEDIR%\ModelSim\projects\button_leds\vsim.wlf transcript >nul 2>&1
exit 0

:error
  echo.
  echo Execution FAILED
  pause
  exit /b 1
