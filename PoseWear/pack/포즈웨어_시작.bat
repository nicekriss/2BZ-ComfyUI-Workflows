@echo off
title PoseWear
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0pw_setup.ps1"
pause
