@echo off
cd /d E:\obsidian-blog\blog
start /B C:\Users\Administrator\hugo\hugo.exe server --noHTTPCache --disableFastRender -p 1313 --buildFuture