$Root = "C:\work\IntuneExport\India"
$Rings =
Invoke-MgGraphRequest `
-Method GET `
-Uri "https://graph.microsoft.com/beta/deviceManagement/deviceConfigurations"

$Rings.value |
Where-Object {
$_.'@odata.type' -like "*update*"
} |
ConvertTo-Json -Depth 50 |
Out-File "$Root\Policies\UpdateRings.json"