@echo off
REM Convert every .webm in this folder to ProRes 4444 .mov (alpha preserved) for After Effects.
REM Drop this file next to your recorded WebM clips and double-click.

where ffmpeg >nul 2>nul
if errorlevel 1 (
  echo ERROR: ffmpeg not found on PATH.
  echo Install it with:  winget install ffmpeg
  echo or grab ffmpeg-release-essentials.zip from https://www.gyan.dev/ffmpeg/builds/
  echo and add its bin folder to PATH.
  pause
  exit /b 1
)

set count=0
for %%f in (*.webm) do (
  echo Converting "%%f" ...
  ffmpeg -y -i "%%f" -c:v prores_ks -profile:v 4444 -pix_fmt yuva444p10le "%%~nf.mov"
  set /a count+=1
)

if %count%==0 (
  echo No .webm files found in this folder.
) else (
  echo Done. Converted %count% clip^(s^) to .mov.
)
pause
