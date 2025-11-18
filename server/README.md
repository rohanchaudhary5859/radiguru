# RadiGuru Mock Backend

This is a lightweight mock backend for local development and integration testing of the RadiGuru iOS app.

Features:
- Mock auth (signup/login)
- CRUD for cases
- AI analyze endpoint (mocked)
- Journals endpoints

Run locally:

Open PowerShell in `server` directory and run:

```powershell
npm install
npm start
```

The server will run on http://localhost:8080 by default.

Notes:
- This is a development mock server and stores data in memory. Restarting the server clears data.
- Replace with a production backend (Postgres, S3 for media, proper auth) when ready.

Quick tests:

1) Health check

```powershell
Invoke-RestMethod -Uri 'http://localhost:8080/health' -Method GET | ConvertTo-Json -Depth 3
```

2) List cases (initially empty)

```powershell
Invoke-RestMethod -Uri 'http://localhost:8080/api/cases' -Method GET | ConvertTo-Json -Depth 5
```

3) Create a case and analyze

```powershell
$json = @'
{
	"summary":"Sample chest infection with consolidation",
	"diagnosis":["pneumonia"],
	"media":[]
}
'@
Invoke-RestMethod -Uri 'http://localhost:8080/api/cases' -Method POST -Body $json -ContentType 'application/json' | ConvertTo-Json -Depth 5

Invoke-RestMethod -Uri 'http://localhost:8080/api/ai/analyze' -Method POST -Body $json -ContentType 'application/json' | ConvertTo-Json -Depth 5
```

4) Upload files (multipart) - example using curl (PowerShell)

```powershell
curl -F "files=@C:\path\to\image1.jpg" -F "files=@C:\path\to\image2.jpg" http://localhost:8080/api/cases/upload
```

5) WebSocket test (simple): connect to ws://localhost:8080 with any WS client and send a message; server will echo.

```
# Using node (example)
const WebSocket = require('ws');
const ws = new WebSocket('ws://localhost:8080');
ws.on('open', () => ws.send('hello'));
ws.on('message', m => console.log('msg', m.toString()));
```
