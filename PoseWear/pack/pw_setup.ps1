# 포즈웨어 설치+실행 (너무바쁜베짱이 설치 팩)
# 처음엔 Node.js·포즈웨어 본체·모델 4개를 알아서 받고, 다음부터는 바로 실행합니다.
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
[Console]::OutputEncoding = [Text.Encoding]::UTF8
$Root = $PSScriptRoot
# Git이 깔린 PC는 tar가 Git용으로 잡혀 C: 경로를 못 읽음 -> 윈도우 기본 tar/curl을 직접 지정
$Tar = Join-Path $env:SystemRoot 'System32\tar.exe'
$Curl = Join-Path $env:SystemRoot 'System32\curl.exe'
$NodeVer = 'v22.23.4'
$PwTag = 'v1.6.0'
$Models = @(
  @{ dir = 'vae';              name = 'qwen_image_vae.safetensors';                                   gb = 0.3;
     url = 'https://huggingface.co/Comfy-Org/Qwen-Image_ComfyUI/resolve/main/split_files/vae/qwen_image_vae.safetensors' },
  @{ dir = 'loras';            name = 'Qwen-Image-Edit-2511-Lightning-4steps-V1.0-bf16.safetensors';  gb = 0.9;
     url = 'https://huggingface.co/lightx2v/Qwen-Image-Edit-2511-Lightning/resolve/main/Qwen-Image-Edit-2511-Lightning-4steps-V1.0-bf16.safetensors' },
  @{ dir = 'text_encoders';    name = 'qwen_2.5_vl_7b_fp8_scaled.safetensors';                        gb = 9.4;
     url = 'https://huggingface.co/Comfy-Org/Qwen-Image_ComfyUI/resolve/main/split_files/text_encoders/qwen_2.5_vl_7b_fp8_scaled.safetensors' },
  @{ dir = 'diffusion_models'; name = 'qwen_image_edit_2511_int8_convrot.safetensors';                gb = 20.6;
     url = 'https://huggingface.co/Comfy-Org/Qwen-Image-Edit_ComfyUI/resolve/main/split_files/diffusion_models/qwen_image_edit_2511_int8_convrot.safetensors' }
)

function Step($n, $t) { Write-Host ''; Write-Host (" [$n/4] " + $t) -ForegroundColor Cyan }
function Ok($t)   { Write-Host ('   OK  ' + $t) -ForegroundColor Green }
function Info($t) { Write-Host ('   ..  ' + $t) -ForegroundColor Gray }
function Fail($t) { Write-Host ''; Write-Host ('   [!] ' + $t) -ForegroundColor Red; exit 1 }
function Get-Json($url) { try { Invoke-RestMethod -Uri $url -TimeoutSec 4 } catch { $null } }
function Fetch($url, $out) {
  # Windows 10/11 기본 curl: 진행 막대 표시, 끊기면 이어받기
  & $Curl -L --fail --retry 3 -C - -# -o $out $url
  if ($LASTEXITCODE -ne 0) { Fail "다운로드 실패: $url  (인터넷 연결을 확인하고 다시 실행하세요)" }
}
function Port-Free($p) {
  try { $l = [Net.Sockets.TcpListener]::new([Net.IPAddress]::Loopback, $p); $l.Start(); $l.Stop(); $true } catch { $false }
}

Clear-Host
Write-Host ''
Write-Host '  PoseWear 설치 팩  -  처음엔 설치, 다음부턴 바로 실행' -ForegroundColor Yellow
Write-Host '  ------------------------------------------------------'

# 1) ComfyUI 찾기 -----------------------------------------------------------
Step 1 'ComfyUI 찾기'
$cands = @()
if ($env:POSEWEAR_LOCAL_URL) { $cands += $env:POSEWEAR_LOCAL_URL.TrimEnd('/') }
$cands += 'http://127.0.0.1:8188', 'http://127.0.0.1:8000'
$Comfy = $null
while (-not $Comfy) {
  foreach ($u in $cands) { if (Get-Json "$u/system_stats") { $Comfy = $u; break } }
  if (-not $Comfy) {
    Write-Host '   [!] 켜져 있는 ComfyUI가 없어요. ComfyUI를 먼저 켜 주세요.' -ForegroundColor Red
    Read-Host '       켰으면 Enter'
  }
}
Ok "ComfyUI 연결: $Comfy"

# 2) Node.js ----------------------------------------------------------------
Step 2 'Node.js 준비'
$sysNode = Get-Command node -ErrorAction SilentlyContinue
$useSys = $false
if ($sysNode -and -not $env:PW_FORCE_PORTABLE_NODE) {
  $v = (& node -v).TrimStart('v').Split('.') | ForEach-Object { [int]$_ }
  if ($v[0] -gt 22 -or ($v[0] -eq 22 -and $v[1] -ge 12)) { $useSys = $true; Ok ("PC에 설치된 Node.js " + (& node -v) + " 사용") }
}
if (-not $useSys) {
  $nodeDir = Join-Path $Root 'runtime\node'
  if (-not (Test-Path (Join-Path $nodeDir 'node.exe'))) {
    Info "Node.js $NodeVer 받는 중 (약 30MB, 이 폴더 안에만 설치)"
    New-Item -ItemType Directory -Force (Join-Path $Root 'runtime') | Out-Null
    $zip = Join-Path $Root 'runtime\node.zip'
    Fetch "https://nodejs.org/dist/$NodeVer/node-$NodeVer-win-x64.zip" $zip
    & $Tar -xf $zip -C (Join-Path $Root 'runtime')
    Rename-Item (Join-Path $Root "runtime\node-$NodeVer-win-x64") 'node'
    Remove-Item $zip
  }
  $env:Path = "$nodeDir;$env:Path"
  Ok ("Node.js " + (& (Join-Path $nodeDir 'node.exe') -v) + " 준비됨")
}

# 3) 포즈웨어 본체 -----------------------------------------------------------
Step 3 '포즈웨어 본체 준비'
$App = Join-Path $Root 'posewear'
if (-not (Test-Path (Join-Path $App 'package.json'))) {
  Info "GitHub에서 포즈웨어 $PwTag 받는 중"
  $zip = Join-Path $Root 'posewear.zip'
  Fetch "https://github.com/atuizz/posewear/archive/refs/tags/$PwTag.zip" $zip
  & $Tar -xf $zip -C $Root
  Rename-Item (Join-Path $Root ("posewear-" + $PwTag.TrimStart('v'))) 'posewear'
  Remove-Item $zip
}
if (-not (Test-Path (Join-Path $App 'node_modules'))) {
  Info '실행에 필요한 부품 설치 중 (처음 한 번, 1~2분)'
  Push-Location $App
  & npm.cmd ci --omit=dev --no-audit --no-fund --loglevel=error
  $rc = $LASTEXITCODE; Pop-Location
  if ($rc -ne 0) { Fail '부품 설치 실패. 인터넷 연결을 확인하고 다시 실행하세요.' }
}
Ok '포즈웨어 본체 준비됨'
# 한국어판: 화면·카드 이름·설명을 한국어로 (v1.6.0 기준 파일, 매번 덮어써서 항상 적용)
$Ko = Join-Path $Root 'ko'
if (Test-Path (Join-Path $Ko 'i18n-ko.js')) {
  Copy-Item -Force (Join-Path $Ko '*.js'), (Join-Path $Ko '*.html') (Join-Path $App 'src')
  Ok '한국어 화면 적용됨'
}

# 4) 모델 4개 ----------------------------------------------------------------
Step 4 '모델 4개 확인 (없으면 자동으로 받기)'
# 커스텀 노드가 vae/VAE처럼 대소문자만 다른 폴더 이름을 등록하면 PowerShell 5.1 기본 JSON 해석이
# 실패해 글자 그대로 돌아옴(12-18 포터블 사용자 제보) -> 대소문자 구분 해석기로 직접 읽기
function Get-FolderPaths($url) {
  try {
    $raw = (Invoke-WebRequest -Uri $url -UseBasicParsing -TimeoutSec 8).Content
    Add-Type -AssemblyName System.Web.Extensions
    $js = New-Object System.Web.Script.Serialization.JavaScriptSerializer
    $js.MaxJsonLength = 67108864
    return $js.DeserializeObject($raw)
  } catch { return $null }
}
# 자동으로 못 찾으면 ComfyUI 폴더를 직접 받기 (포터블은 ComfyUI_windows_portable 폴더를 넣어도 됨)
function Ask-ModelsDir {
  Write-Host ''
  Write-Host '   [!] ComfyUI 모델 폴더를 자동으로 못 찾았어요.' -ForegroundColor Yellow
  Write-Host '       ComfyUI 폴더를 이 창에 끌어다 놓고 Enter 를 눌러 주세요.' -ForegroundColor Yellow
  Write-Host '       (포터블이면 ComfyUI_windows_portable 폴더째 넣어도 돼요)' -ForegroundColor Gray
  while ($true) {
    $d = (Read-Host '       폴더').Trim().Trim('"').Trim("'")
    foreach ($c in @((Join-Path $d 'models'), (Join-Path $d 'ComfyUI\models'), $d)) {
      if ($d -and (Split-Path $c -Leaf) -eq 'models' -and (Test-Path $c)) { return $c }
    }
    Write-Host '       그 안에 models 폴더가 안 보여요. 다시 넣어 주세요.' -ForegroundColor Red
  }
}
$paths = Get-FolderPaths "$Comfy/internal/folder_paths"
$alias = @{ diffusion_models = @('diffusion_models', 'unet'); text_encoders = @('text_encoders', 'clip'); vae = @('vae'); loras = @('loras') }
$manual = $env:PW_MODELS_DIR
$todo = @()
foreach ($m in $Models) {
  $dst = $null
  if ($env:PW_MODELS_DIR) {
    $dst = Join-Path $env:PW_MODELS_DIR $m.dir
    $have = Test-Path (Join-Path $dst $m.name)
  } else {
    $list = Get-Json "$Comfy/models/$($m.dir)"
    $have = $list -and ($list -contains $m.name)
  }
  if (-not $have -and -not $dst) {
    if ($paths -is [System.Collections.IDictionary] -and $paths.ContainsKey($m.dir)) {
      $ps = @($paths[$m.dir] | Where-Object { $_ -is [string] -and $_ -notmatch '\\output\\' })
      foreach ($a in $alias[$m.dir]) { if (-not $dst) { $dst = $ps | Where-Object { (Split-Path $_ -Leaf) -eq $a } | Select-Object -First 1 } }
      if (-not $dst) { $dst = $ps | Select-Object -First 1 }
    }
    if (-not $dst) {
      if (-not $manual) { $manual = Ask-ModelsDir }
      $dst = Join-Path $manual $m.dir
      foreach ($a in $alias[$m.dir]) { if (Test-Path (Join-Path $manual $a)) { $dst = Join-Path $manual $a; break } }
    }
  }
  $label = "models\$($m.dir)\$($m.name)"
  if ($have) { Ok "있음  $label" } else { Info ("없음  $label  (" + $m.gb + 'GB)'); $todo += @{ m = $m; dst = $dst; label = $label } }
}
if ($todo.Count) {
  $need = ($todo | ForEach-Object { $_.m.gb } | Measure-Object -Sum).Sum
  $drive = (Get-Item $todo[0].dst -ErrorAction SilentlyContinue)
  if (-not $drive) { New-Item -ItemType Directory -Force $todo[0].dst | Out-Null; $drive = Get-Item $todo[0].dst }
  $free = [math]::Round((Get-PSDrive $drive.PSDrive.Name).Free / 1GB, 1)
  Info ("받을 용량 약 " + [math]::Round($need, 1) + "GB / 남은 공간 " + $free + 'GB')
  if ($free -lt $need + 2) { Fail '디스크 공간이 모자라요. 공간을 비우고 다시 실행하세요.' }
  $i = 0
  foreach ($t in $todo) {
    $i++
    Write-Host ''
    Write-Host ("   받는 중 ($i/" + $todo.Count + ")  " + $t.label) -ForegroundColor Yellow
    New-Item -ItemType Directory -Force $t.dst | Out-Null
    $part = Join-Path $t.dst ($t.m.name + '.part')
    Fetch $t.m.url $part
    Move-Item -Force $part (Join-Path $t.dst $t.m.name)
    Ok "받음  $($t.label)"
  }
}

# 실행 ----------------------------------------------------------------------
$port = 8787
if ($env:PORT) { $port = [int]$env:PORT }
while (-not (Port-Free $port)) { Info "$port 포트는 다른 프로그램이 쓰는 중 -> $($port + 10)"; $port += 10 }
$env:PORT = "$port"
$env:POSEWEAR_LOCAL_ENGINE = 'comfyui'
$env:POSEWEAR_LOCAL_URL = $Comfy
$env:POSEWEAR_COMFY_WORKFLOW = Join-Path $Root 'posewear_qwen2511_lightning4.json'
$url = "http://127.0.0.1:$port/#studio"
Write-Host ''
Write-Host '  ------------------------------------------------------'
Write-Host "  준비 끝!  포즈웨어 주소: $url" -ForegroundColor Green
Write-Host '  브라우저가 곧 열립니다. 쓰는 동안 이 창은 닫지 마세요.'
Write-Host ''
if (-not $env:POSEWEAR_NO_BROWSER) {
  Start-Process powershell -WindowStyle Hidden -ArgumentList '-NoProfile', '-Command',
    "for(`$i=0;`$i -lt 60;`$i++){try{Invoke-WebRequest -UseBasicParsing -TimeoutSec 2 'http://127.0.0.1:$port/' | Out-Null; Start-Process '$url'; break}catch{Start-Sleep 1}}"
}
Set-Location $App
& npm.cmd start
