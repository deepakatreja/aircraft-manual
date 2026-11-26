Add-Type -AssemblyName System.IO.Compression, System.IO.Compression.FileSystem
$root = Join-Path $env:USERPROFILE 'aircraft-manual'
$zip = Join-Path $root 'dist\aircraft-manual.zip'
if (Test-Path $zip) { Remove-Item $zip }
$z = [IO.Compression.ZipFile]::Open($zip, 'Create')
[IO.Compression.ZipFileExtensions]::CreateEntryFromFile($z, (Join-Path $root 'skills\aircraft-manual\SKILL.md'), 'aircraft-manual/SKILL.md') | Out-Null
$z.Dispose()
[IO.Compression.ZipFile]::OpenRead($zip).Entries.FullName
