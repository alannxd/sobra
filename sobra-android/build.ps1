# Gera o APK da Sobra sem Android Studio/Gradle.
# Uso:  .\build.ps1            (versão 1)
#       .\build.ps1 -Versao 2 -Nome 1.1   (para lançar atualização: aumente -Versao)
param([int]$Versao = 1, [string]$Nome = '1.0')
# os programas do SDK escrevem avisos no stderr; cada etapa confere o código de saída
$ErrorActionPreference = 'Continue'
Set-Location $PSScriptRoot
$sdk = "$env:LOCALAPPDATA\Android\Sdk"
$bt  = "$sdk\build-tools\36.1.0"
$aj  = "$sdk\platforms\android-36\android.jar"
$jdk = Split-Path (Split-Path (Get-Command java).Source)

if (Test-Path build) { Remove-Item -Recurse -Force build }
New-Item -ItemType Directory -Force build\gen, build\classes, build\dex | Out-Null

Write-Host '1/6 Recursos...'
& "$bt\aapt2.exe" compile --dir res -o build\res.zip
if ($LASTEXITCODE) { throw 'aapt2 compile falhou' }
# (assets entram no passo 4: o aapt2 no Windows grava os caminhos com "\", que o Android não lê)
& "$bt\aapt2.exe" link -o build\base.apk -I $aj --manifest AndroidManifest.xml `
  --min-sdk-version 24 --target-sdk-version 36 --version-code $Versao --version-name $Nome `
  --java build\gen build\res.zip
if ($LASTEXITCODE) { throw 'aapt2 link falhou' }

Write-Host '2/6 Java...'
$src = @(Get-ChildItem src, build\gen -Recurse -Filter *.java | ForEach-Object FullName)
& "$jdk\bin\javac.exe" -nowarn -Xlint:-options -source 8 -target 8 -bootclasspath $aj -d build\classes @src
if ($LASTEXITCODE) { throw 'javac falhou' }

Write-Host '3/6 DEX...'
$cls = @(Get-ChildItem build\classes -Recurse -Filter *.class | ForEach-Object FullName)
& "$bt\d8.bat" --release --min-api 24 --lib $aj --output build\dex @cls
if ($LASTEXITCODE) { throw 'd8 falhou' }

Write-Host '4/6 Empacotando...'
Copy-Item build\base.apk build\unsigned.apk
Add-Type -AssemblyName System.IO.Compression, System.IO.Compression.FileSystem
$zip = [System.IO.Compression.ZipFile]::Open((Resolve-Path build\unsigned.apk), 'Update')
[void][System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, (Resolve-Path build\dex\classes.dex), 'classes.dex')
$base = (Resolve-Path assets).Path
foreach ($f in Get-ChildItem assets -Recurse -File) {
  $name = 'assets/' + $f.FullName.Substring($base.Length + 1).Replace('\', '/')
  [void][System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, $f.FullName, $name)
}
$zip.Dispose()
& "$bt\zipalign.exe" -p -f 4 build\unsigned.apk build\aligned.apk
if ($LASTEXITCODE) { throw 'zipalign falhou' }

Write-Host '5/6 Assinatura...'
$ks = 'assinatura\sobra.keystore'; $pw = 'assinatura\senha.txt'
if (-not (Test-Path $ks)) {
  New-Item -ItemType Directory -Force assinatura | Out-Null
  $senha = -join ((48..57) + (65..90) + (97..122) | Get-Random -Count 24 | ForEach-Object { [char]$_ })
  Set-Content -Path $pw -Value $senha -NoNewline -Encoding ascii
  & "$jdk\bin\keytool.exe" -genkeypair -keystore $ks -alias sobra -keyalg RSA -keysize 2048 -validity 10000 `
    -storepass $senha -keypass $senha -dname 'CN=Sobra, O=Sobra, C=BR' 2>&1 | Out-Null
  if ($LASTEXITCODE) { throw 'keytool falhou' }
}
& "$bt\apksigner.bat" sign --ks $ks --ks-key-alias sobra --ks-pass "file:$pw" --out Sobra.apk build\aligned.apk
if ($LASTEXITCODE) { throw 'apksigner falhou' }

Write-Host '6/6 Conferindo...'
& "$bt\apksigner.bat" verify --print-certs Sobra.apk | Select-Object -First 1
$mb = [Math]::Round((Get-Item Sobra.apk).Length / 1MB, 2)
Write-Host "Pronto: Sobra.apk ($mb MB)"
