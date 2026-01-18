# Plan: macOS Compatibility for EQSpellParser

Migrate to .NET 10, replace the native lzma.dll with a managed cross-platform library, and exclude winparser from the solution for non-Windows builds. Keep existing AssemblyInfo.cs files for versioning.

## Steps

1. ✅ **Convert to SDK-style .NET 10 projects** — Rewrote `core/EQSpellParser.csproj` and `parser/parser.csproj` as SDK-style projects targeting `net10.0` with `<GenerateAssemblyInfo>false</GenerateAssemblyInfo>` to preserve existing `AssemblyInfo.cs` files. Updated `winparser/winparser.csproj` to target `net10.0-windows` with WinForms enabled.

2. ✅ **Replace SevenZip/lzma.dll with LZMA-SDK** — Added `LZMA-SDK` NuGet package to the core project. The `Decompress` method in `core/Patcher.cs` uses the same API as before (`SevenZip.Compression.LZMA.Decoder`), but now from the managed NuGet package instead of native DLL.

3. ✅ **Update solution configuration** — Modified `eqspellparser.sln` to use SDK-style project GUIDs. Created `eqspellparser-crossplatform.slnf` solution filter for building only core and parser on non-Windows platforms.

4. ✅ **Modernize HTTP client usage** — Replaced deprecated `WebClient` in `core/Patcher.cs` with `HttpClient` for .NET 10 compatibility and better cross-platform support.

5. ✅ **Remove obsolete files and update build** — Deleted the native `lzma.dll`, removed `packages.config`. Updated `download/build.bat` to use `dotnet publish --self-contained` for single-file output. Created `download/build.sh` for macOS/Linux builds.

## Testing

Verified on macOS (arm64):
- `dotnet run --project parser/parser.csproj -- update` downloads and decompresses spell files successfully
- `dotnet run --project parser/parser.csproj -- id 13` parses and displays spell data correctly
