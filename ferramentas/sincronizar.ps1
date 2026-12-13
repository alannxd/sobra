# Copia o index.html principal para o app Android (bibliotecas locais, funciona sem internet)
# e para a versão instalável pelo navegador (PWA).
# Uso, na raiz do projeto:  .\ferramentas\sincronizar.ps1
$r = Split-Path -Parent $PSScriptRoot
$enc = New-Object Text.UTF8Encoding $false
$t = [IO.File]::ReadAllText("$r\index.html")
$fontBlock = '<link rel="preconnect" href="https://fonts.googleapis.com">' + "`n" + '<link href="https://fonts.googleapis.com/css2?family=Sora:wght@500;600;700&family=Plus+Jakarta+Sans:wght@400;500;600;700&display=swap" rel="stylesheet">'
if (-not $t.Contains($fontBlock)) { throw 'Bloco de fontes não encontrado no index.html' }

# Android: troca CDN por arquivos locais
$a = $t.Replace($fontBlock, '<link href="fonts.css" rel="stylesheet">').
  Replace('https://cdn.jsdelivr.net/npm/lucide@1.89.0/dist/umd/lucide.min.js', 'lib/lucide.min.js').
  Replace('https://cdn.jsdelivr.net/npm/motion@15.0.0/dist/motion.js', 'lib/motion.js').
  Replace('https://cdn.jsdelivr.net/npm/canvas-confetti@1.9.3/dist/confetti.browser.min.js', 'lib/confetti.browser.min.js')
[IO.File]::WriteAllText("$r\sobra-android\assets\www\index.html", $a, $enc)

# PWA: manifest, ícones e service worker
$head = '<link rel="manifest" href="manifest.webmanifest">' + "`n" + '<link rel="apple-touch-icon" href="icons/icon-192.png">' + "`n" + '<meta name="apple-mobile-web-app-capable" content="yes">' + "`n" + '<meta name="apple-mobile-web-app-status-bar-style" content="black-translucent">' + "`n" + '<meta name="apple-mobile-web-app-title" content="Sobra">' + "`n"
$p = $t.Replace('<link rel="preconnect"', $head + '<link rel="preconnect"').
  Replace('</body>', "<script>if('serviceWorker' in navigator&&location.protocol.startsWith('http'))navigator.serviceWorker.register('sw.js').catch(()=>{});</script>`n</body>")
[IO.File]::WriteAllText("$r\sobra-app\index.html", $p, $enc)
'Sincronizado: sobra-android/assets/www e sobra-app'
