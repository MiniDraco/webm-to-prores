@echo off
REM For clips recorded WITHOUT Transparent BG (no alpha needed).
REM Produces smaller ProRes 422 HQ .mov files. Use convert_all.bat instead if you need transparency.

where ffmpeg >nul 2>nul
if errorlevel 1 (
  echo ERROR: ffmpeg not found on PATH. See README.md for install steps.
  pause
  exit /b 1
)

set count=0
for %%f in (*.webm) do (
  echo Converting "%%f" ...
  ffmpeg -y -i "%%f" -c:v prores_ks -profile:v 3 -pix_fmt yuv422p10le "%%~nf.mov"
  set /a count+=1
)

if %count%==0 (
  echo No .webm files found in this folder.
) else (
  echo Done. Converted %count% clip^(s^) to .mov.
)
pause
