# PC Atolyesi kurulumu (Windows 10 ve 11). Yonetici izni istemez, yalnizca kendi klasorune yazar.
#   kur      irm https://arsaliakbal-glitch.github.io/pc-atolyesi/kur.ps1 | iex
#   kaldir   $env:PCA_KALDIR=1; irm https://arsaliakbal-glitch.github.io/pc-atolyesi/kur.ps1 | iex
& {
$ErrorActionPreference = 'Stop'; $ProgressPreference = 'SilentlyContinue'
function U($s) { [regex]::Unescape($s) }
$adres = if ($env:PCA_ADRES) { $env:PCA_ADRES } else { 'https://arsaliakbal-glitch.github.io/pc-atolyesi' }; $sha = '888bc9be78508819354a132ae7ef8637ccba189e2c23d216348b235d303516b5'; $boy = 52439375
$kok = if ($env:PCA_KLASOR) { $env:PCA_KLASOR } else { Join-Path $env:LOCALAPPDATA 'PC-Atolyesi' }
$ad = (U 'PC At\u00f6lyesi'); $kisa = @((Join-Path ([Environment]::GetFolderPath('Programs')) "$ad.lnk"), (Join-Path ([Environment]::GetFolderPath('Desktop')) "$ad.lnk"))
$dosyalar = 'PC-Atolyesi.exe', 'OKUBENI.txt', 'LISANSLAR.txt'
$e = [string][char]27; $s = @{ ekran = $false; gec = $null; kod = [Console]::OutputEncoding }
function Close-Ekran {
  if ($s.ekran) { [Console]::Write("$e[0m$e[?7h$e[?25h$e[?1049l"); $s.ekran = $false; try { [Console]::OutputEncoding = $s.kod } catch {} }
  if ($s.gec) { # gecici klasorde yalnizca bu kurulumun indirdikleri var
    foreach ($x in $dosyalar) { if ([IO.File]::Exists("$($s.gec)\PC-Atolyesi\$x")) { [IO.File]::Delete("$($s.gec)\PC-Atolyesi\$x") } }
    if ([IO.File]::Exists("$($s.gec)\oyun.zip")) { try { [IO.File]::Delete("$($s.gec)\oyun.zip") } catch {} }
    foreach ($x in "$($s.gec)\PC-Atolyesi", $s.gec) { if ([IO.Directory]::Exists($x)) { try { [IO.Directory]::Delete($x) } catch {} } }
    $s.gec = $null
  }
}
try {
if ($env:PCA_KALDIR) {
  $env:PCA_KALDIR = $null
  if ([IO.File]::Exists("$kok\PC-Atolyesi.exe")) {
    foreach ($x in $dosyalar) { [IO.File]::Delete("$kok\$x") }; try { [IO.Directory]::Delete($kok) } catch {}
    if (-not $env:PCA_KLASOR) { foreach ($k in $kisa) { [IO.File]::Delete($k) } }
    Write-Host (U 'PC At\u00f6lyesi kald\u0131r\u0131ld\u0131. Oyun kay\u0131tlar\u0131n duruyor.')
  } else { Write-Host (U 'PC At\u00f6lyesi bu bilgisayarda kurulu de\u011fil.') }
  return
}
if ($PSVersionTable.PSVersion.Major -ge 6 -and -not $IsWindows) { throw (U 'Bu komut Windows i\u00e7in. Linux komutu sitede.') }
if ([Environment]::OSVersion.Version.Major -lt 10) { throw (U 'Oyun Windows 10 ya da 11 ister.') }
if (-not [Environment]::Is64BitOperatingSystem) { throw (U 'Oyun 64 bit Windows ister.') }
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
[void][IO.Directory]::CreateDirectory($kok)
if ((New-Object IO.DriveInfo ([IO.Path]::GetPathRoot($kok))).AvailableFreeSpace -lt 320MB) { throw (U 'Diskte 320 MB bo\u015f yer gerekiyor.') }
$s.gec = Join-Path $kok ('.inen-' + [guid]::NewGuid().ToString('N').Substring(0, 8)); [void][IO.Directory]::CreateDirectory($s.gec)
$sis = if ([Environment]::OSVersion.Version.Build -ge 22000) { 'Windows 11, 64 bit' } else { 'Windows 10, 64 bit' }

$parcaAd = @((U 'Kasa'),(U 'G\u00fc\u00e7 kayna\u011f\u0131'),(U 'Anakart'),(U '\u0130\u015flemci'),(U 'So\u011futucu'),(U 'Bellek'),(U 'Disk'),(U 'Ekran kart\u0131'),(U 'Kablolar')); $renk = @(240,246,65,252,246,136,173,250,179); $esik = @(0,10,22,36,48,60,70,80,92); $kay = @(24,14,8,4,2,0)
$fan = @(@((U '   \u2502   '),(U ' \u2500\u2500\u25cf\u2500\u2500 '),(U '   \u2502   ')), @((U '  \u2572 \u2571  '),(U '   \u25cf   '),(U '  \u2571 \u2572  ')))
$parca = @(
    @(@(4,2,(U '\u256d\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u256e')),@(4,3,(U '\u2502                                                \u2502')),@(4,4,(U '\u2502                                                \u2502')),@(4,5,(U '\u2502                                                \u2502')),@(4,6,(U '\u2502                                                \u2502')),@(4,7,(U '\u2502                                                \u2502')),@(4,8,(U '\u2502                                                \u2502')),@(4,9,(U '\u2502                                                \u2502')),@(4,10,(U '\u2502                                                \u2502')),@(4,11,(U '\u2502                                                \u2502')),@(4,12,(U '\u2502                                                \u2502')),@(4,13,(U '\u251c\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2524')),@(4,14,(U '\u2502                                                \u2502')),@(4,15,(U '\u2502                                                \u2502')),@(4,16,(U '\u2502                                                \u2502')),@(4,17,(U '\u2570\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u256f')),@(8,18,(U '\u2580\u2580\u2580')),@(47,18,(U '\u2580\u2580\u2580')),@(43,3,(U '\u250c\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2510')),@(43,4,(U '\u2502       \u2502')),@(43,5,(U '\u2502       \u2502')),@(43,6,(U '\u2502       \u2502')),@(43,7,(U '\u2514\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2518')),@(43,8,(U '\u250c\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2510')),@(43,9,(U '\u2502       \u2502')),@(43,10,(U '\u2502       \u2502')),@(43,11,(U '\u2502       \u2502')),@(43,12,(U '\u2514\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2518'))),
    @(@(6,14,(U '\u250c\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2510')),@(6,15,(U '\u2502 VOLKAN      850W \u2502')),@(6,16,(U '\u2514\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2518'))),
    @(@(8,3,(U '\u250c\u2500 ANKA B650 \u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2510')),@(8,4,(U '\u2502                             \u2502')),@(8,5,(U '\u2502                             \u2502')),@(8,6,(U '\u2502                             \u2502')),@(8,7,(U '\u2502                             \u2502')),@(8,8,(U '\u2502                             \u2502')),@(8,9,(U '\u2502                             \u2502')),@(8,10,(U '\u2502                             \u2502')),@(8,11,(U '\u2502                             \u2502')),@(8,12,(U '\u2514\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2518'))),
    @(@(15,5,(U '\u250c\u2500\u2500\u2500\u2500\u2510')),@(15,6,(U '\u2502KORA\u2502')),@(15,7,(U '\u2514\u2500\u2500\u2500\u2500\u2518'))),
    @(@(13,4,(U '\u250f\u2501\u2501\u2501\u2501\u2501\u2501\u2501\u2513')),@(13,5,(U '\u2503       \u2503')),@(13,6,(U '\u2503       \u2503')),@(13,7,(U '\u2503       \u2503')),@(13,8,(U '\u2517\u2501\u2501\u2501\u2501\u2501\u2501\u2501\u251b'))),
    @(@(26,4,(U '\u2588 \u2588')),@(26,5,(U '\u2588 \u2588')),@(26,6,(U '\u2588 \u2588')),@(26,7,(U '\u2588 \u2588')),@(26,8,(U '\u2588 \u2588'))),
    @(,@(13,9,(U '\u2590 TAZI 1TB \u258c'))),
    @(@(9,10,(U '\u2588\u2580\u2580\u2580\u2580\u2580\u2580\u2580\u2580\u2580\u2580\u2580\u2580\u2580\u2580\u2580\u2580\u2580\u2580\u2580\u2580\u2580\u2580\u2580\u2580\u2580\u2580\u2580\u2580\u2580\u2580\u2588')),@(9,11,(U '\u2588  S\u0130MURG X70                  \u2588')),@(9,12,(U '\u2588\u2584\u2584\u2584\u2584\u2584\u2584\u2584\u2584\u2584\u2584\u2584\u2584\u2584\u2584\u2584\u2584\u2584\u2584\u2584\u2584\u2584\u2584\u2584\u2584\u2584\u2584\u2584\u2584\u2584\u2584\u2588'))),
    @(@(26,15,(U '\u2501\u2501\u2501\u2501\u2501\u2501\u2501\u2501\u2501\u2501\u2501\u2501\u2501\u2501\u2501\u256f')),@(41,14,(U '\u2503')),@(41,13,(U '\u2503')),@(41,12,(U '\u2503')),@(41,11,(U '\u256e')))
)
$d = @{ takili = 0; adim = 0; kare = 0; ox = 0; oy = 0; degis = $true; eski = 0 }; $o = New-Object Text.StringBuilder; $cizgi = ([string][char]0x2501) * 50
function Add-Yer($x, $y, $c, $m) { [void]$o.Append("$e[$($y + $d.oy);$($x + $d.ox)H$e[38;5;${c}m$m") }
function Add-Parca($i, $dx, $c) { foreach ($r in $parca[$i]) { Add-Yer ($r[0] + $dx) $r[1] $c $r[2] } }
function Add-Pervane($x, $y, $c, $h) { $f = $fan[[int][math]::Floor($d.kare / $h) % 2]; for ($i = 0; $i -lt 3; $i++) { Add-Yer $x ($y + $i) $c $f[$i] } }
function Show-Sahne($yuzde, $durum, $isik) { # kasa yalnizca bir sey degisince yeniden cizilir, titremez
  [void]$o.Clear(); $h = if ($isik) { 1 } else { 3 }
  $kayan = $d.takili -lt $parca.Count -and $yuzde -ge $esik[$d.takili]; if ($h -ne $d.eski) { $d.degis = $true; $d.eski = $h }
  if ($kayan -or $d.degis) {
    $n = if ($d.takili -eq 0) { 1 } else { 54 }; for ($j = 2; $j -lt 18; $j++) { Add-Yer $n $j 240 "$e[K" }; Add-Yer 1 18 240 "$e[K"
    for ($j = 0; $j -lt $d.takili; $j++) { $c = $renk[$j]; if ($isik -and $j -eq 5) { $c = 222 }; Add-Parca $j 0 $c }
  }
  $c = if ($isik) { 179 } else { 244 }
  if ($d.takili -gt 0) { Add-Pervane 44 4 $c $h; Add-Pervane 44 9 $c $h }; if ($d.takili -gt 4) { Add-Pervane 14 5 $c $h }
  $d.degis = $kayan
  if ($kayan) { Add-Parca $d.takili $kay[$d.adim] $renk[$d.takili]; $d.adim++; if ($d.adim -ge $kay.Count) { $d.adim = 0; $d.takili++ } }
  Add-Yer 4 1 179 $ad; Add-Yer 49 1 240 '2.1.1'
  $n = [int][math]::Floor($yuzde / 2); Add-Yer 4 20 179 $cizgi.Substring(0, $n); Add-Yer (4 + $n) 20 237 $cizgi.Substring($n)
  Add-Yer 4 21 252 "$durum$e[K"; Add-Yer 4 22 240 $sis
  [Console]::Write("$e[?2026h" + $o.ToString() + "$e[?2026l"); $d.kare++
}
try { $gen = [Console]::WindowWidth; $yuk = [Console]::WindowHeight } catch { $gen = 0; $yuk = 0 }
if (-not [Console]::IsOutputRedirected -and $gen -ge 60 -and $yuk -ge 23) {
  [Console]::OutputEncoding = New-Object Text.UTF8Encoding $false; $s.ekran = $true; $d.ox = [int][math]::Floor(($gen - 58) / 2) + 1; $d.oy = [int][math]::Floor(($yuk - 22) / 2)
  [Console]::Write("$e[?1049h$e[?25l$e[?7l$e[2J")
  $hx = 28, 33, 37, 39, 37, 33, 28, 23, 19, 17, 19, 23; $hy = 5, 5, 7, 10, 13, 15, 15, 15, 13, 10, 7, 5
  for ($i = 0; $i -lt 12; $i++) { [void]$o.Clear(); Add-Yer $hx[$i] $hy[$i] 179 (([string][char]0x2588) * 2); [Console]::Write($o.ToString()); Start-Sleep -Milliseconds 45 }
  [void]$o.Clear(); Add-Yer 23 10 252 $ad; [Console]::Write($o.ToString()); Start-Sleep -Milliseconds 450
  for ($i = 0; $i -lt 12; $i++) { [void]$o.Clear(); Add-Yer $hx[$i] $hy[$i] 240 '  '; [Console]::Write($o.ToString()); Start-Sleep -Milliseconds 20 }
  [void]$o.Clear(); Add-Yer 23 10 240 (' ' * 11); [Console]::Write($o.ToString())
} else { Write-Host "$ad 2.1.1"; Write-Host $sis }

$f = Join-Path $s.gec 'oyun.zip'; $w = New-Object Net.WebClient; $is = $w.DownloadFileTaskAsync("$adres/dosya/PC-Atolyesi-Windows.zip", $f); $son = -1
while ($true) {
  $bitti = $is.IsCompleted
  if ($bitti -and $is.IsFaulted) { throw ((U 'dosya indirilemedi. \u0130nternet ba\u011flant\u0131s\u0131n\u0131 kontrol et. ') + $is.Exception.GetBaseException().Message) }
  $n = 0; if ([IO.File]::Exists($f)) { $n = (New-Object IO.FileInfo $f).Length }
  $yz = [int][math]::Min(100, [math]::Floor($n * 100 / $boy)); $mb = "$([int][math]::Floor($n / 1000000)) / $([int][math]::Floor($boy / 1000000)) MB"
  if ($s.ekran) {
    $m = if ($d.takili -lt $parca.Count -and $yz -ge $esik[$d.takili]) { $parcaAd[$d.takili] + (U ' tak\u0131l\u0131yor') } else { (U '\u0130ndiriliyor') }
    Show-Sahne $yz "$m, $mb" $false; if ($bitti -and ($d.takili -ge $parca.Count -or $yz -lt 100)) { break }; Start-Sleep -Milliseconds 40
  } else {
    $k = [int][math]::Floor($yz / 10); if ($k -ne $son) { $son = $k; Write-Host ((U '\u0130ndiriliyor: %') + $yz) }; if ($bitti) { break }; Start-Sleep -Milliseconds 300
  }
}
$w.Dispose()
$ps = [PowerShell]::Create().AddScript({ param($f, $h, $g)
  $a = [Security.Cryptography.SHA256]::Create(); $t = [IO.File]::OpenRead($f)
  try { $x = [BitConverter]::ToString($a.ComputeHash($t)).Replace('-', '').ToLower() } finally { $t.Dispose() }
  if ($x -ne $h) { return 'bozuk' }
  Add-Type -AssemblyName System.IO.Compression.FileSystem; [IO.Compression.ZipFile]::ExtractToDirectory($f, $g); 'tamam' }).AddArgument($f).AddArgument($sha).AddArgument($s.gec)
$el = $ps.BeginInvoke(); $i = 0
while (-not $el.IsCompleted -or ($s.ekran -and $i -lt 26)) { if ($s.ekran) { Show-Sahne 100 (U 'Dosyalar denetleniyor ve a\u00e7\u0131l\u0131yor') $true }; $i++; Start-Sleep -Milliseconds 50 }
$sonuc = $ps.EndInvoke($el) | Select-Object -Last 1; $ps.Dispose(); if ($sonuc -ne 'tamam') { throw (U 'inen dosya bozuk. Komutu yeniden \u00e7al\u0131\u015ft\u0131r.') }
$exe = Join-Path $kok 'PC-Atolyesi.exe'
try { foreach ($x in $dosyalar) { [IO.File]::Copy("$($s.gec)\PC-Atolyesi\$x", "$kok\$x", $true) } } catch { throw (U 'oyun a\u00e7\u0131kken g\u00fcncellenemez. Oyunu kapat\u0131p yeniden dene.') }
if (-not $env:PCA_KLASOR) { $kb = New-Object -ComObject WScript.Shell; foreach ($k in $kisa) { try { $l = $kb.CreateShortcut($k); $l.TargetPath = $exe; $l.WorkingDirectory = $kok; $l.Save() } catch {} } }
if ($s.ekran) { for ($i = 0; $i -lt 14; $i++) { Show-Sahne 100 (U 'Haz\u0131r. Oyun a\u00e7\u0131l\u0131yor') $true; Start-Sleep -Milliseconds 50 } }
Close-Ekran
Write-Host ("$ad " + (U 'kuruldu.')); Write-Host ((U 'Yeri:  ') + $kok); if (-not $env:PCA_KLASOR) { Write-Host (U 'Ba\u015flat men\u00fcs\u00fcnde ve masa\u00fcst\u00fcnde duruyor.') }
if (-not $env:PCA_ACMA) { Start-Process -FilePath $exe -WorkingDirectory $kok }
} catch { $h = $_.Exception.Message; Close-Ekran; Write-Host ((U 'Kurulum tamamlanmad\u0131: ') + $h) -ForegroundColor Yellow } finally { Close-Ekran }
}
