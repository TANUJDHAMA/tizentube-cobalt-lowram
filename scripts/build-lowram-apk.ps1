# Build TizenTube Cobalt v2.0.3 Low-RAM APK from upstream cobalt-arm.apk
param(
    [string]$InputApk = "",
    [string]$OutApk = (Join-Path $PSScriptRoot "..\prebuilt\TizenTube-Cobalt-v2.0.3-LowRAM-arm.apk"),
    [string]$ApktoolJar = "",
    [string]$BuildToolsDir = "",
    [string]$Keystore = "$env:USERPROFILE\.android\debug.keystore",
    [string]$KeyAlias = "androiddebugkey",
    [string]$StorePass = "android",
    [string]$KeyPass = "android"
)

$ErrorActionPreference = "Stop"
$work = Join-Path $PSScriptRoot "..\_work"
New-Item -ItemType Directory -Force -Path $work | Out-Null

if (-not $ApktoolJar) {
    $cand = Get-ChildItem $PSScriptRoot\.. -Filter "apktool*.jar" -Recurse | Select-Object -First 1
    if ($cand) { $ApktoolJar = $cand.FullName }
    else {
        $dlDir = Join-Path $work "tools"
        New-Item -ItemType Directory -Force -Path $dlDir | Out-Null
        & gh release download -R iBotPeaches/Apktool -p "apktool_*.jar" -D $dlDir --clobber
        $ApktoolJar = (Get-ChildItem $dlDir -Filter "apktool_*.jar" | Select-Object -First 1).FullName
    }
}

if (-not $BuildToolsDir) {
    $sdk = if ($env:ANDROID_HOME) { $env:ANDROID_HOME } else { "$env:LOCALAPPDATA\Android\Sdk" }
    $BuildToolsDir = (Get-ChildItem "$sdk\build-tools" -Directory | Sort-Object Name -Descending | Select-Object -First 1).FullName
}
$zipalign = Join-Path $BuildToolsDir "zipalign.exe"
$apksigner = Join-Path $BuildToolsDir "apksigner.bat"
if (!(Test-Path $zipalign) -or !(Test-Path $apksigner)) { throw "Android SDK build-tools not found in $BuildToolsDir" }

if (-not $InputApk) {
    $InputApk = Join-Path $work "cobalt-arm.apk"
    if (!(Test-Path $InputApk)) {
        Write-Host "Downloading TizenTube Cobalt v2.0.3 (cobalt-arm.apk)..."
        Invoke-WebRequest -Uri "https://github.com/reisxd/TizenTubeCobalt/releases/download/v2.0.3/cobalt-arm.apk" -OutFile $InputApk
    }
}

$decoded = Join-Path $work "decoded"
if (Test-Path $decoded) { Remove-Item -Recurse -Force $decoded }
& java -jar $ApktoolJar d -f -r $InputApk -o $decoded
if ($LASTEXITCODE -ne 0) { throw "apktool decode failed" }

$modRoot = Join-Path $PSScriptRoot "..\modified-smali"
foreach ($rel in @(
    "dev\cobalt\util\JavaSwitches.smali",
    "dev\cobalt\coat\CommandLineOverrideHelper.smali",
    "dev\cobalt\coat\CobaltActivity.smali",
    "dev\cobalt\coat\AdvertisingId.smali"
)) {
    Copy-Item (Join-Path $modRoot $rel) (Join-Path $decoded "smali_classes2\$rel") -Force
}

$unaligned = Join-Path $work "unaligned.apk"
New-Item -ItemType Directory -Force -Path (Split-Path -Parent $OutApk) | Out-Null
& java -jar $ApktoolJar b $decoded -o $unaligned
if ($LASTEXITCODE -ne 0) { throw "apktool build failed" }

& $zipalign -f -p 4 $unaligned $OutApk
if ($LASTEXITCODE -ne 0) { throw "zipalign failed" }

if (!(Test-Path $Keystore)) {
    & keytool -genkey -v -keystore $Keystore -storepass $StorePass -alias $KeyAlias -keypass $KeyPass -keyalg RSA -keysize 2048 -validity 10000 -dname "CN=Android Debug,O=Android,C=US"
}
& $apksigner sign --ks $Keystore --ks-pass "pass:$StorePass" --key-pass "pass:$KeyPass" $OutApk
if ($LASTEXITCODE -ne 0) { throw "apksigner failed" }
& $apksigner verify -v $OutApk

Write-Host "Built and verified: $OutApk"
