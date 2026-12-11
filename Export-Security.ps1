
$Root = "C:\work\IntuneExport\India"
$Endpoint =
Invoke-MgGraphRequest `
-Method GET `
-Uri "https://graph.microsoft.com/beta/deviceManagement/intents"

$Endpoint.value |
ConvertTo-Json -Depth 100 |
Out-File "$Root\Policies\EndpointSecurity.json"