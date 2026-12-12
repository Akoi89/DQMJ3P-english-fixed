# DQMJ3P_source_check.ps1 - read-only. Checks a decrypted Dragon Quest Monsters: Joker 3 Professional
# base .cci against the file the card-safe xdelta patch was built from. The header areas that differ
# between a digital dump and a cartridge dump are zeroed in memory before hashing, so they are ignored.
# Usage: powershell -ExecutionPolicy Bypass -File DQMJ3P_source_check.ps1 "path\to\decrypted.cci"
# Or right-click it, Run with PowerShell, and drag the .cci into the window when it asks.
param([Parameter(Position = 0)][string]$Path)
$Asked = $false
if (-not $Path) {
    $Path = Read-Host "Drag your decrypted base .cci into this window, then press Enter"
    $Asked = $true
}
$Path = $Path.Trim().Trim('"')
function Stop-Check {
    param([int]$Code)
    if ($Asked) { [void](Read-Host "Press Enter to close") }
    exit $Code
}

$ExpectedSize = 1591599104
$ChunkSize = 67108864
# regions ignored (zeroed before hashing): off, len, what
$Scrub = @(
    @(0x0, 16384, "NCSD header (card seed lives here)"),
    @(0x4000, 2560, "partition 0 NCCH header, exheader, access descriptor"),
    @(0x6E00, 512, "ExeFS header"),
    @(0x487600, 14016, "ExeFS icon file"),
    @(0x5ECC4000, 512, "partition 1 (manual) NCCH header")
)
# 64 MiB chunks: off, len, sha256 of the scrubbed chunk from the reference source
$Chunks = @(
    @(0x0, 67108864, "fabd802f51d562b2bb41ea01fd021f5242a444c6ba68912e8546335a66f077ac"),
    @(0x4000000, 67108864, "bb696f427292d97cc4416d036805b44c9cb997aba7aa27ce9e4f390700bc141c"),
    @(0x8000000, 67108864, "28f1817650f3b311fe77bf9bc17eeaa3abf280b20294b31e5ecbc80032e803f5"),
    @(0xC000000, 67108864, "985c9cc2b87bd63369415e0437e78b77ead29e3b012cfad6f7d01630d1a854db"),
    @(0x10000000, 67108864, "af3b2acdf8dfd15f09c24c42dee1a1443e92996b421b4458abef15641be1f74b"),
    @(0x14000000, 67108864, "f9a39706892518096d9b1dcddd406360890e33007be4fd8b41c7fe9c5ff87019"),
    @(0x18000000, 67108864, "ca0e1496d976d096611af9b38545e6f1947cf545078dce4016118020fd48b0cb"),
    @(0x1C000000, 67108864, "0e0793e9d833a0eda8208777ef92d625a1fc1e29c0ab1875dc00f165a21cab4a"),
    @(0x20000000, 67108864, "8e3c1d4599d5b036daa475abfc80c27de915f9d0d98a1a4428bc61e5fbf031ad"),
    @(0x24000000, 67108864, "f992cf11c86f0e4cbd8e622a8f777c2abc3b838db8f276c7d2108144a39da425"),
    @(0x28000000, 67108864, "b886aaa3d458a1cdcc240354033bd8da7a2b9dc2f0b05fa780c7591c3472dfa7"),
    @(0x2C000000, 67108864, "9d258951813f46e13a65bd4ea4ad9bd38da3ab8f5e0ffa7f79e4f367dbe73ad0"),
    @(0x30000000, 67108864, "9d1d0efc23ef82b0141061d1ea122ae9d43d8af0192df123e478cb3e42e5df0a"),
    @(0x34000000, 67108864, "ea8622a573602b84f87b1c782311efd67b2fd3fcd5122b84f4d3775b3105c60b"),
    @(0x38000000, 67108864, "9593139fe17eb994c4870bfd5b0282ac4a08db0c17959decd898be9e4a06c6b4"),
    @(0x3C000000, 67108864, "0870a14b0a6d7c4ec1ca41956612dd3bf7a11b33222420e5718c0a726d168854"),
    @(0x40000000, 67108864, "79ef0def39324ba9cd8baeb05e02b6d81d41fcb2e33a6b0bd171ec3a5209299a"),
    @(0x44000000, 67108864, "2376b7e0cc4833ddac93ff7765a9d2dc4239fcd9f2ddb7e2d9cc3fa9c05c800c"),
    @(0x48000000, 67108864, "f21ba319eb8ba42baef9fdc41ba65d365df6c0fc609a8fc7032f2a1ed6951d70"),
    @(0x4C000000, 67108864, "9125ceac5b5950397b97df3adc8b397d6cee72c8763e28d9562dd9a976da80e6"),
    @(0x50000000, 67108864, "4d91f817d1a29b96e4043bce8768db7ecd9843243423fcee5adf3aed4ec3f075"),
    @(0x54000000, 67108864, "7db1019fc9ede4b6209b390252be3a0dc595dad34ecd03ba7f50db5fc9dad13a"),
    @(0x58000000, 67108864, "b6fd776e880e7b3c282d09c3fc048063a1bc8b1529b83cbe8cf8a7c91f85e1e5"),
    @(0x5C000000, 48095232, "6a2b4b35dc7a6bda1ca1ffc6edea7cc87952b8963c6553777292927fa1febbe0")
)
# finer segments (chunk and area boundaries), used to name what a mismatching chunk overlaps
$Segs = @(
    @(0x0, 16384, "NCSD header", "4fe7b59af6de3b665b67788cc2f99892ab827efae3a467342b3bb4e3bc8e5bfe"),
    @(0x4000, 2560, "NCCH header / exheader area (partition 0)", "8ce8ba8e726ee8925e6560d86ac35be1097691d1cfac888e6bd20e804ea9eb15"),
    @(0x4A00, 8192, "logo", "dd8c470edf60553b03fd5a42304923b47625409ae04d61a3208122547edc5150"),
    @(0x6A00, 1024, "plain region", "876423fa8d2f6312284c1ef25c25220b88f4aa0d9f22779ae96f98fe5637e8a5"),
    @(0x6E00, 512, "ExeFS header", "076a27c79e5ace2a3d47f9dd2e83e4ff6ea8872b3c2218f66c92b89b55f36560"),
    @(0x7000, 4471784, "ExeFS .code", "dbd7f86f3cae261c078364506383f775c8635ea0871461cb23da9f3bf32e58a6"),
    @(0x44ABE8, 24, "ExeFS padding", "9d908ecfb6b256def8b49a7c504e6c889c4b0e41fe6ce3e01863dd7b61a20aa0"),
    @(0x44AC00, 248024, "ExeFS banner", "70d06014442ceb763363eb796ce8817f9269a278798a4b0c19373f8b57bb11ba"),
    @(0x4874D8, 296, "ExeFS padding", "250f52cb2d6f1966a29f6ac771fa1cd185b8f8531396c8a4026c0fe635617e0c"),
    @(0x487600, 14016, "ExeFS icon", "95af0e7e28f21bd090e5ba888288a8e91cdf7046c6a24af0ab33254167eee030"),
    @(0x48ACC0, 832, "ExeFS padding", "e0084b66cb4a03e2aba6cc7342eead6a91610ad915d66f9ae2c734f99b772ac7"),
    @(0x48B000, 62345216, "RomFS (partition 0)", "f66423b5161acaf87446d1269173f7063a3c9437d3a070ddf45b9a4efcb55a6a"),
    @(0x4000000, 67108864, "RomFS (partition 0)", "bb696f427292d97cc4416d036805b44c9cb997aba7aa27ce9e4f390700bc141c"),
    @(0x8000000, 67108864, "RomFS (partition 0)", "28f1817650f3b311fe77bf9bc17eeaa3abf280b20294b31e5ecbc80032e803f5"),
    @(0xC000000, 67108864, "RomFS (partition 0)", "985c9cc2b87bd63369415e0437e78b77ead29e3b012cfad6f7d01630d1a854db"),
    @(0x10000000, 67108864, "RomFS (partition 0)", "af3b2acdf8dfd15f09c24c42dee1a1443e92996b421b4458abef15641be1f74b"),
    @(0x14000000, 67108864, "RomFS (partition 0)", "f9a39706892518096d9b1dcddd406360890e33007be4fd8b41c7fe9c5ff87019"),
    @(0x18000000, 67108864, "RomFS (partition 0)", "ca0e1496d976d096611af9b38545e6f1947cf545078dce4016118020fd48b0cb"),
    @(0x1C000000, 67108864, "RomFS (partition 0)", "0e0793e9d833a0eda8208777ef92d625a1fc1e29c0ab1875dc00f165a21cab4a"),
    @(0x20000000, 67108864, "RomFS (partition 0)", "8e3c1d4599d5b036daa475abfc80c27de915f9d0d98a1a4428bc61e5fbf031ad"),
    @(0x24000000, 67108864, "RomFS (partition 0)", "f992cf11c86f0e4cbd8e622a8f777c2abc3b838db8f276c7d2108144a39da425"),
    @(0x28000000, 67108864, "RomFS (partition 0)", "b886aaa3d458a1cdcc240354033bd8da7a2b9dc2f0b05fa780c7591c3472dfa7"),
    @(0x2C000000, 67108864, "RomFS (partition 0)", "9d258951813f46e13a65bd4ea4ad9bd38da3ab8f5e0ffa7f79e4f367dbe73ad0"),
    @(0x30000000, 67108864, "RomFS (partition 0)", "9d1d0efc23ef82b0141061d1ea122ae9d43d8af0192df123e478cb3e42e5df0a"),
    @(0x34000000, 67108864, "RomFS (partition 0)", "ea8622a573602b84f87b1c782311efd67b2fd3fcd5122b84f4d3775b3105c60b"),
    @(0x38000000, 67108864, "RomFS (partition 0)", "9593139fe17eb994c4870bfd5b0282ac4a08db0c17959decd898be9e4a06c6b4"),
    @(0x3C000000, 67108864, "RomFS (partition 0)", "0870a14b0a6d7c4ec1ca41956612dd3bf7a11b33222420e5718c0a726d168854"),
    @(0x40000000, 67108864, "RomFS (partition 0)", "79ef0def39324ba9cd8baeb05e02b6d81d41fcb2e33a6b0bd171ec3a5209299a"),
    @(0x44000000, 67108864, "RomFS (partition 0)", "2376b7e0cc4833ddac93ff7765a9d2dc4239fcd9f2ddb7e2d9cc3fa9c05c800c"),
    @(0x48000000, 67108864, "RomFS (partition 0)", "f21ba319eb8ba42baef9fdc41ba65d365df6c0fc609a8fc7032f2a1ed6951d70"),
    @(0x4C000000, 67108864, "RomFS (partition 0)", "9125ceac5b5950397b97df3adc8b397d6cee72c8763e28d9562dd9a976da80e6"),
    @(0x50000000, 67108864, "RomFS (partition 0)", "4d91f817d1a29b96e4043bce8768db7ecd9843243423fcee5adf3aed4ec3f075"),
    @(0x54000000, 67108864, "RomFS (partition 0)", "7db1019fc9ede4b6209b390252be3a0dc595dad34ecd03ba7f50db5fc9dad13a"),
    @(0x58000000, 67108864, "RomFS (partition 0)", "b6fd776e880e7b3c282d09c3fc048063a1bc8b1529b83cbe8cf8a7c91f85e1e5"),
    @(0x5C000000, 46940160, "RomFS (partition 0)", "198fa8d841ab084c550112c7d0f32ebdb5677eae743e49edfdf5b292793af4b0"),
    @(0x5ECC4000, 512, "NCCH header (partition 1, manual)", "076a27c79e5ace2a3d47f9dd2e83e4ff6ea8872b3c2218f66c92b89b55f36560"),
    @(0x5ECC4200, 3584, "manual header area / exheader", "6cf1b57d59e7111bc218dfb01dda93ac0f776715599a1c69f89035bd20c16a10"),
    @(0x5ECC5000, 1150976, "RomFS (partition 1, manual)", "ec2fb81b4aeb5b15f93f69afafc0060ac7a5125dd4ae6d6cce28f62f2fa4bddd")
)

function Get-Sha256Hex {
    param([byte[]]$Buf, [int]$Start, [int]$Count)
    $sha = [System.Security.Cryptography.SHA256]::Create()
    try { $d = $sha.ComputeHash($Buf, $Start, $Count) } finally { $sha.Dispose() }
    return (-join ($d | ForEach-Object { $_.ToString("x2") }))
}

function Read-Exact {
    param([System.IO.FileStream]$S, [long]$Off, [byte[]]$Buf, [int]$Count)
    [void]$S.Seek($Off, [System.IO.SeekOrigin]::Begin)
    $got = 0
    while ($got -lt $Count) {
        $n = $S.Read($Buf, $got, $Count - $got)
        if ($n -le 0) { break }
        $got += $n
    }
    return $got
}

if (-not (Test-Path -LiteralPath $Path)) {
    Write-Host "File not found: $Path"
    Write-Host "VERDICT: MISMATCH"
    Stop-Check 1
}

$size = (Get-Item -LiteralPath $Path).Length
Write-Host "File: $Path"
Write-Host ("Size: {0:N0} bytes (expected {1:N0}) {2}" -f $size, $ExpectedSize, $(if ($size -eq $ExpectedSize) { "OK" } else { "DIFFERENT" }))

$ok = $true

function Get-Magic {
    param([byte[]]$Buf, [int]$Off)
    $s = ""
    for ($k = 0; $k -lt 4; $k++) {
        $b = $Buf[$Off + $k]
        if ($b -ge 0x20 -and $b -le 0x7E) { $s += [char]$b } else { $s += "?" }
    }
    return $s
}

$stream = [System.IO.File]::OpenRead($Path)
try {
    $hdr = New-Object byte[] 0x200
    [void](Read-Exact $stream 0 $hdr 0x200)
    $ncsd = Get-Magic $hdr 0x100
    Write-Host ("NCSD magic: " + $ncsd)
    if ($ncsd -ne "NCSD") { Write-Host "Not an NCSD (.cci) file, partition list skipped." }
    for ($p = 0; $p -lt 8 -and $ncsd -eq "NCSD"; $p++) {
        $mo = [BitConverter]::ToUInt32($hdr, 0x120 + 8 * $p)
        $ml = [BitConverter]::ToUInt32($hdr, 0x124 + 8 * $p)
        if ($ml -eq 0) { continue }
        $pOff = [long]$mo * 512
        $pLen = [long]$ml * 512
        $n = New-Object byte[] 0x200
        $got = 0
        if (($pOff + 0x200) -le $size) { $got = Read-Exact $stream $pOff $n 0x200 }
        if ($got -lt 0x200) {
            Write-Host ("partition {0}: offset=0x{1:X} size=0x{2:X} (outside the file)" -f $p, $pOff, $pLen)
            continue
        }
        $magic = Get-Magic $n 0x100
        $tid = [BitConverter]::ToUInt64($n, 0x108).ToString("X16")
        Write-Host ("partition {0}: offset=0x{1:X} size=0x{2:X} magic={3} titleid={4} crypto=0x{5:X2} flags7=0x{6:X2} ({7})" -f $p, $pOff, $pLen, $magic, $tid, $n[0x18B], $n[0x18F], $(if (($n[0x18F] -band 4) -ne 0) { "decrypted" } else { "NOT marked decrypted" }))
    }
    Write-Host ""
    Write-Host "Checking in 64 MiB chunks (header areas that differ between dumps are ignored):"
    $buf = New-Object byte[] $ChunkSize
    $bad = 0
    $i = 0
    foreach ($c in $Chunks) {
        $off = [long]$c[0]; $len = [int]$c[1]
        $got = 0
        if ($off -lt $size) { $got = Read-Exact $stream $off $buf $len }
        if ($got -lt $len) {
            Write-Host ("  chunk {0,2} off=0x{1:X9} len={2,9}  MISMATCH  (file ends early, read {3} bytes)" -f $i, $off, $len, $got)
            $bad++; $i++; $ok = $false
            continue
        }
        foreach ($s in $Scrub) {
            $lo = [Math]::Max($off, [long]$s[0]); $hi = [Math]::Min($off + $len, [long]$s[0] + [long]$s[1])
            if ($lo -lt $hi) { [Array]::Clear($buf, [int]($lo - $off), [int]($hi - $lo)) }
        }
        $h = Get-Sha256Hex $buf 0 $len
        if ($h -eq $c[2]) {
            Write-Host ("  chunk {0,2} off=0x{1:X9} len={2,9}  MATCH" -f $i, $off, $len)
        } else {
            $bad++; $ok = $false
            Write-Host ("  chunk {0,2} off=0x{1:X9} len={2,9}  MISMATCH" -f $i, $off, $len)
            foreach ($s in $Segs) {
                $so = [long]$s[0]; $sl = [int]$s[1]
                if ($so -lt $off -or $so -ge ($off + $len)) { continue }
                $sh = Get-Sha256Hex $buf ([int]($so - $off)) $sl
                if ($sh -ne $s[3]) {
                    Write-Host ("            differs: {0}  (0x{1:X}..0x{2:X})" -f $s[2], $so, ($so + $sl))
                }
            }
        }
        $i++
    }
} finally {
    $stream.Dispose()
}

Write-Host ""
if ($ok -and $size -gt $ExpectedSize) {
    Write-Host "Every chunk of game data matches. The file has extra data after the end; the patch ignores it."
}
if ($ok) {
    Write-Host "VERDICT: MATCH"
    Stop-Check 0
} else {
    Write-Host "VERDICT: MISMATCH"
    Stop-Check 1
}
