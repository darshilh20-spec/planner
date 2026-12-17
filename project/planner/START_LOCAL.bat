@echo off
cd /d "%~dp0"
where py >nul 2>nul
if %errorlevel%==0 (
  start "Arshpreet's Little World" http://localhost:3000
  py -m http.server 3000
  goto :eof
)
where python >nul 2>nul
if %errorlevel%==0 (
  start "Arshpreet's Little World" http://localhost:3000
  python -m http.server 3000
  goto :eof
)
where node >nul 2>nul
if %errorlevel%==0 (
  start "Arshpreet's Little World" http://localhost:3000
  node -e "const h=require('http'),f=require('fs'),p=require('path');h.createServer((q,s)=>{let u=decodeURIComponent(q.url.split('?')[0]);if(u==='/')u='/index.html';let x=p.join(process.cwd(),u);f.readFile(x,(e,d)=>{if(e){s.writeHead(404);s.end('Not found');return}let ext=p.extname(x);s.setHeader('Content-Type',ext==='.css'?'text/css':ext==='.js'?'text/javascript':'text/html; charset=utf-8');s.end(d)})}).listen(3000,()=>console.log('Open http://localhost:3000'))"
  goto :eof
)
echo Python or Node.js was not found. Install neither yet; tell ChatGPT and it will provide another no-install option.
pause
