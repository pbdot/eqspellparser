@echo off
REM Build script for Windows
REM For cross-platform CLI builds, use: dotnet publish ../parser/parser.csproj -c Release -r <RID> --self-contained
REM Where <RID> is: win-x64, osx-x64, osx-arm64, linux-x64, etc.

echo Building winparser (Windows only)...
dotnet publish ..\winparser\winparser.csproj -c Release -r win-x64 --self-contained -p:PublishSingleFile=true -o .

echo Building parser CLI...
dotnet publish ..\parser\parser.csproj -c Release -r win-x64 --self-contained -p:PublishSingleFile=true -o .

del parser.zip 2>nul
zip -add parser readme.txt ..\license.txt winparser.exe parser.exe winparser.config -path=none