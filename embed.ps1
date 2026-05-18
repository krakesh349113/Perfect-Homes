$htmlFile = "c:\Users\krake\Desktop\parfackt home\index.html"
$cssFile = "c:\Users\krake\Desktop\parfackt home\style.css"

$htmlContent = Get-Content $htmlFile -Raw
$cssContent = Get-Content $cssFile -Raw

$heroBytes = [System.IO.File]::ReadAllBytes("c:\Users\krake\Desktop\parfackt home\images\hero-home.png")
$heroBase64 = [System.Convert]::ToBase64String($heroBytes)
$heroDataUrl = "data:image/png;base64," + $heroBase64

$livingBytes = [System.IO.File]::ReadAllBytes("c:\Users\krake\Desktop\parfackt home\images\living-room.png")
$livingBase64 = [System.Convert]::ToBase64String($livingBytes)
$livingDataUrl = "data:image/png;base64," + $livingBase64

$kitchenBytes = [System.IO.File]::ReadAllBytes("c:\Users\krake\Desktop\parfackt home\images\kitchen.png")
$kitchenBase64 = [System.Convert]::ToBase64String($kitchenBytes)
$kitchenDataUrl = "data:image/png;base64," + $kitchenBase64

# Replace Unsplash URLs with Data URLs
$htmlContent = $htmlContent.Replace("https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?auto=format&fit=crop&w=1920&q=80", $heroDataUrl)
$htmlContent = $htmlContent.Replace("https://images.unsplash.com/photo-1600210492486-724fe5c67fb0?auto=format&fit=crop&w=800&q=80", $livingDataUrl)
$htmlContent = $htmlContent.Replace("https://images.unsplash.com/photo-1556910103-1c02745a8728?auto=format&fit=crop&w=800&q=80", $kitchenDataUrl)

Set-Content -Path $htmlFile -Value $htmlContent

$cssContent = $cssContent.Replace("https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?auto=format&fit=crop&w=1920&q=80", $heroDataUrl)

Set-Content -Path $cssFile -Value $cssContent

Write-Output "Done"
