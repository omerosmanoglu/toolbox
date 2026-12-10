$kok    = "W:\"          # buraya istediğin kök yolu yaz: C:\Windows, D:\ vb.
$eskiIP = "192.168.1.37"
$yeniIP = "192.168.37.37"

$sh = New-Object -ComObject Shell.Application

Get-ChildItem -Path $kok -Recurse -Force -Include *.lnk,*.url -ErrorAction SilentlyContinue | ForEach-Object {
    try {
        if ($_.Extension -eq ".url") {
            $icerik = Get-Content $_.FullName -Raw
            if ($icerik -like "*$eskiIP*") {
                Set-Content $_.FullName ($icerik.Replace($eskiIP,$yeniIP)) -Encoding ASCII
                Write-Host "Guncellendi (url): $($_.FullName)" -ForegroundColor Green
            }
            return
        }

        $link = $sh.Namespace($_.DirectoryName).ParseName($_.Name).GetLink
        $degisti = $false

        foreach ($p in "Path","Arguments","WorkingDirectory") {
            $deger = $link.$p
            if ($deger -and $deger -like "*$eskiIP*") {
                $link.$p = $deger.Replace($eskiIP,$yeniIP)
                $degisti = $true
            }
        }

        if ($degisti) {
            $link.Save()
            Write-Host "Guncellendi: $($_.FullName) -> $($link.Path)" -ForegroundColor Green
        }
    } catch {
        Write-Host "HATA: $($_.FullName) - $($_.Exception.Message)" -ForegroundColor Red
    }
}