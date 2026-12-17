# A3 Desktop Personal AI - local server (127.0.0.1 only, owner only)
$ErrorActionPreference = 'SilentlyContinue'
$port = 8765
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add("http://127.0.0.1:$port/")
try { $listener.Start() } catch { Write-Host "Port $port is busy. Close the other A3 AI window first."; Read-Host "Press Enter"; exit 1 }
Write-Host "A3 Desktop Personal AI: http://127.0.0.1:$port/  (close this window to stop)"
Start-Process "http://127.0.0.1:$port/"
while ($listener.IsListening) {
  $ctx = $listener.GetContext()
  $req = $ctx.Request; $res = $ctx.Response
  try {
    if ($req.Url.AbsolutePath -eq '/api/tags') {
      $body = (Invoke-WebRequest -Uri 'http://127.0.0.1:11434/api/tags' -UseBasicParsing -TimeoutSec 10).Content
      $bytes = [Text.Encoding]::UTF8.GetBytes($body); $res.ContentType = 'application/json'
    } elseif ($req.Url.AbsolutePath -eq '/api/chat' -and $req.HttpMethod -eq 'POST') {
      $reader = New-Object IO.StreamReader($req.InputStream, [Text.Encoding]::UTF8)
      $payload = $reader.ReadToEnd()
      $r = Invoke-WebRequest -Uri 'http://127.0.0.1:11434/api/chat' -Method POST -Body ([Text.Encoding]::UTF8.GetBytes($payload)) -ContentType 'application/json' -UseBasicParsing -TimeoutSec 600
      $bytes = $r.RawContentStream.ToArray(); $res.ContentType = 'application/json'
    } else {
      $bytes = [IO.File]::ReadAllBytes((Join-Path $root 'index.html')); $res.ContentType = 'text/html; charset=utf-8'
    }
    $res.ContentLength64 = $bytes.Length
    $res.OutputStream.Write($bytes, 0, $bytes.Length)
  } catch {
    $msg = [Text.Encoding]::UTF8.GetBytes('{"error":"Ollama not reachable. Open Ollama first."}')
    try { $res.StatusCode = 502; $res.ContentType = 'application/json'; $res.ContentLength64 = $msg.Length; $res.OutputStream.Write($msg, 0, $msg.Length) } catch {}
  }
  try { $res.OutputStream.Close() } catch {}
}
