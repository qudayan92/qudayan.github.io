# Hugo Dev Server Startup
Set-Location "E:\obsidian-blog\blog"
Start-Process -FilePath "C:\Users\Administrator\hugo\hugo.exe" -ArgumentList "server","--noHTTPCache","--disableFastRender","-p","1313","--buildFuture" -WindowStyle Hidden