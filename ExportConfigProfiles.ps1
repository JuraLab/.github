
$Root = "C:\work\IntuneExport\India"
$SettingsCatalog =
Invoke-MgGraphRequest `
-Method GET `
-Uri "https://graph.microsoft.com/beta/deviceManagement/configurationPolicies"

$SettingsCatalog.value |
ConvertTo-Json -Depth 100 |
Out-File "$Root\Policies\SettingsCatalog.json"