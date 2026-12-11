$Root = "C:\work\IntuneExport\India"

$Autopilot =
Invoke-MgGraphRequest `
-Method GET `
-Uri "https://graph.microsoft.com/beta/deviceManagement/windowsAutopilotDeploymentProfiles"

$Autopilot.value |
ConvertTo-Json -Depth 50 |
Out-File "$Root\Policies\Autopilot.json"