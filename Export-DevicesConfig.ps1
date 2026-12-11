
$Root = "C:\work\IntuneExport\India"
$Configs =
Invoke-MgGraphRequest `
-Method GET `
-Uri "https://graph.microsoft.com/beta/deviceManagement/deviceConfigurations"

$Configs.value |
ConvertTo-Json -Depth 50 |
Out-File "$Root\Policies\DeviceConfigurations.json"