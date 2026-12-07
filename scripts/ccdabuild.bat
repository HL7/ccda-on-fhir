@ECHO OFF
REM =============================================================================
REM scripts\ccdabuild.bat - project controller: OUR steps, then the managed publisher.
REM Run from anywhere; it changes to the repo root (parent of scripts\) itself.
REM Ours (not managed by ig-publisher-scripts; safe to maintain).
REM   1. scripts\genexamples.bat - SUSHI + generate/verify highlighted examples
REM   2. _genonce.bat            - the managed HL7 publisher script (untouched,
REM                                not tracked in git; fetch with _updatePublisher.bat)
REM A failed example check aborts BEFORE the publisher runs.
REM Any arguments are passed through to _genonce.bat.
REM =============================================================================
PUSHD "%~dp0.."
CALL "%~dp0genexamples.bat"
IF ERRORLEVEL 1 (
  ECHO [ccdabuild] Aborted: example generation/checks failed. Publisher NOT run.
  POPD
  EXIT /B 1
)
CALL _genonce.bat %*
SET rc=%ERRORLEVEL%
POPD
EXIT /B %rc%
