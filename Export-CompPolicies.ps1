
$Root = "C:\work\IntuneExport\India"
$Compliance =
Invoke-MgGraphRequest `
-Method GET `
-Uri "https://graph.microsoft.com/beta/deviceManagement/deviceCompliancePolicies"

$Compliance.value |
ConvertTo-Json -Depth 100 |
Out-File "$Root\Policies\Compliance.json"