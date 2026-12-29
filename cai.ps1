# Viet hoa Tavern of Spear v0.39f: tim game, tai ban moi nhat, chep de ban cu. File save khong bi dung toi.
# Chay:  irm https://github.com/buiductuan2884-max/tos-viet-hoa/releases/latest/download/cai.ps1 | iex
# Chu khong dau vi PowerShell 5.1 co the doc nham bang ma khi tai ve.
& {
    $Url = 'https://github.com/buiductuan2884-max/tos-viet-hoa/releases/latest/download/VietHoa.zip'
    $ErrorActionPreference = 'Stop'
    $ProgressPreference = 'SilentlyContinue'   # thanh tien trinh lam PowerShell 5.1 tai rat cham
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor 3072   # TLS 1.2

    function Ask($q) { (Read-Host "$q (y/n)") -match '^\s*[yc]' }   # go gi khac y (hoac c = co) deu la khong
    function Test-Game($d) { $d -and (Test-Path -LiteralPath "$d\Tavern_of_Spear.exe") -and (Test-Path -LiteralPath "$d\game\archive.rpa") }
    function Find-Game($roots) {
        foreach ($r in $roots) {
            Get-ChildItem -LiteralPath $r -Filter Tavern_of_Spear.exe -Recurse -File -ErrorAction SilentlyContinue |
                Where-Object { $_.FullName -notlike '*$Recycle.Bin*' -and (Test-Game $_.DirectoryName) } | ForEach-Object { $_.DirectoryName }
        }
    }

    $tmp = Join-Path $env:TEMP ('tos_viethoa_' + [guid]::NewGuid().ToString('N'))
    try {
        while (Get-Process Tavern_of_Spear -ErrorAction SilentlyContinue) { Read-Host 'Game dang mo. Hay luu va tat game, roi bam Enter' | Out-Null }

        Write-Host 'Dang tim Tavern of Spear tren may, co the mat vai phut...'
        $here = (Get-Location -PSProvider FileSystem).ProviderPath
        if (Test-Game $here) { $found = @($here) }
        else {
            $near = 'Desktop', 'Downloads', 'Documents', 'OneDrive' | ForEach-Object { "$env:USERPROFILE\$_" } | Where-Object { Test-Path -LiteralPath $_ }
            $found = @(Find-Game $near | Select-Object -Unique)
            if (-not $found) {
                $drives = [IO.DriveInfo]::GetDrives() | Where-Object { $_.IsReady -and $_.DriveType -in 'Fixed', 'Removable' } | ForEach-Object { $_.Name }
                $found = @(Find-Game $drives | Select-Object -Unique)
            }
        }

        if ($found.Count -eq 1) { $dir = $found[0] }
        elseif ($found.Count) {
            for ($i = 0; $i -lt $found.Count; $i++) { Write-Host "  $($i + 1). $($found[$i])" }
            do {
                $n = (Read-Host 'May co nhieu ban game. Go so cua ban dang choi (de trong la thoat)').Trim()
                if (-not $n) { return }
            } until ($n -match '^\d{1,3}$' -and [int]$n -ge 1 -and [int]$n -le $found.Count)
            $dir = $found[[int]$n - 1]
        }
        else {
            do {
                $dir = (Read-Host 'Khong tim thay game. Dan duong dan thu muc co Tavern_of_Spear.exe (de trong la thoat)').Trim().Trim('"')
                if (-not $dir) { return }
            } until (Test-Game $dir)
        }
        Write-Host "Thu muc game: $dir"
        if ((Get-Item -LiteralPath "$dir\game\archive.rpa").Length -ne 798554678 -and
            -not (Ask 'Ban game nay khong phai v0.39f, cai vao co the bi loi. Van tiep tuc?')) { return }

        if (-not (Ask 'Tai ban Viet hoa moi nhat?')) { Write-Host 'Da thoat, chua tai gi.'; return }
        Write-Host 'Dang tai...'
        New-Item -ItemType Directory $tmp | Out-Null
        Invoke-WebRequest $Url -OutFile "$tmp\v.zip" -UseBasicParsing
        Expand-Archive -LiteralPath "$tmp\v.zip" -DestinationPath "$tmp\v"
        $src = "$tmp\v\game"
        if (-not (Test-Path -LiteralPath "$src\tl\Vietnamese\vietnamese_bundle.rpy")) { throw 'File tai ve thieu ban dich.' }

        $new = Get-Content -LiteralPath "$tmp\v\version.txt" -TotalCount 1
        $verFile = "$dir\game\tl\Vietnamese\version.txt"
        if (Test-Path -LiteralPath "$dir\game\tl\Vietnamese") {
            $old = if (Test-Path -LiteralPath $verFile) { Get-Content -LiteralPath $verFile -TotalCount 1 } else { 'khong ro so' }
            Write-Host "Game da co ban Viet hoa: $old. Ban vua tai: $new. Save va cac mod khac giu nguyen."
            if (-not (Ask 'Ghi de ban Viet hoa hien tai?')) { Write-Host 'Da thoat, giu nguyen ban cu.'; return }
        }

        # Lan dau cai: giu file goc cua game, cung cho voi bo cai 1.3
        $bak = "$dir\VietHoa_Backup\files\game\tl\None"
        if (-not (Test-Path -LiteralPath "$dir\game\zz_vietnamese.rpy") -and -not (Test-Path -LiteralPath $bak)) {
            New-Item -ItemType Directory -Force $bak | Out-Null
            Get-ChildItem -LiteralPath "$dir\game\tl\None" -File -ErrorAction SilentlyContinue | Copy-Item -Destination $bak
        }

        foreach ($f in Get-ChildItem -LiteralPath $src -Recurse -File) {
            $to = "$dir\game" + $f.FullName.Substring($src.Length)
            New-Item -ItemType Directory -Force (Split-Path $to) | Out-Null
            Copy-Item -LiteralPath $f.FullName -Destination $to -Force
            if ($to -match '\.rpym?$' -and (Test-Path -LiteralPath "${to}c")) { Remove-Item -LiteralPath "${to}c" -Force }   # ban da bien dich cua file cu
        }
        Set-Content -LiteralPath $verFile $new
        Write-Host "XONG. Da cai ban Viet hoa $new. Mo game len choi, lan dau mo hoi lau." -ForegroundColor Green
    }
    catch {
        Write-Host "CHUA CAI DUOC: $($_.Exception.Message)" -ForegroundColor Red
        Write-Host 'Kiem tra mang, tat game, roi chay lai dong lenh. Chay lai bao nhieu lan cung duoc.'
    }
    finally { if (Test-Path -LiteralPath $tmp) { Remove-Item -LiteralPath $tmp -Recurse -Force } }
}
