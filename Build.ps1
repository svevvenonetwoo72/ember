param([switch]$Installer)
# Run from an extracted copy of the source package on Windows with .NET 9 SDK.
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
Add-Type -AssemblyName System.IO.Compression.FileSystem
$archive = [IO.Compression.ZipFile]::Open("$PSScriptRoot\worker.zip",[IO.Compression.ZipArchiveMode]::Update)
try {
    foreach ($name in @("bridge.py","packs.py")) {
        $old = $archive.GetEntry($name)
        if ($old) { $old.Delete() }
        [IO.Compression.ZipFileExtensions]::CreateEntryFromFile($archive,"$PSScriptRoot\src\$name",$name) | Out-Null
    }
} finally {
    $archive.Dispose()
}
dotnet publish src/Ember.csproj -c Release -o dist
if ($LASTEXITCODE -ne 0) { throw "Publish failed" }
if ($Installer) {
    if (!(Test-Path .\tools\wix.exe)) {
        dotnet tool install wix --tool-path tools --version 5.0.2
        if ($LASTEXITCODE -ne 0) { throw "WiX installation failed" }
    }
    .\tools\wix.exe extension add WixToolset.UI.wixext/5.0.2
    if ($LASTEXITCODE -ne 0) { throw "WiX UI extension unavailable" }
    .\tools\wix.exe build src/Setup.wxs -arch x64 -ext WixToolset.UI.wixext -d Source=src -d Bin=dist -intermediateFolder obj -o dist/Ember-Setup.msi
    if ($LASTEXITCODE -ne 0) { throw "MSI build failed" }
}
