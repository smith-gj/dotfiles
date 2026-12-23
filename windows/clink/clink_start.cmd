@echo off
rem Clink runs this at the start of every cmd session.

rem Unix tools that ship with Git (grep, cat, touch, head, tail, rm...).
rem Added last, so Windows keeps its own find and sort.
if exist "%ProgramFiles%\Git\usr\bin\ls.exe" set "PATH=%PATH%;%ProgramFiles%\Git\usr\bin"

rem ls uses eza when it is installed, otherwise Git's plain ls.
where /q eza
if errorlevel 1 (
  doskey ls=ls --color=auto $*
  doskey ll=ls -lh --color=auto $*
  doskey la=ls -lah --color=auto $*
) else (
  doskey ls=eza --icons=auto --group-directories-first $*
  doskey ll=eza -l --icons=auto --group-directories-first --git $*
  doskey la=eza -la --icons=auto --group-directories-first --git $*
  doskey lt=eza --tree --level=2 --icons=auto $*
)
doskey grep=grep --color=auto $*
doskey clear=cls
doskey pwd=cd
doskey ..=cd ..
