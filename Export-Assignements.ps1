$Root = "C:\work\IntuneExport\India"

$Manifest = @()

foreach($Policy in $SettingsCatalog.value)
{
    try{

        $Assignments =
        Invoke-MgGraphRequest `
        -Method GET `
        -Uri "https://graph.microsoft.com/beta/deviceManagement/configurationPolicies/$($Policy.id)/assignments"

        $Manifest += [PSCustomObject]@{

            PolicyName = $Policy.name

            PolicyId = $Policy.id

            Groups = $Assignments.value.target.groupId
        }
    }
    catch{}
}

$Manifest |
ConvertTo-Json -Depth 50 |
Out-File "$Root\Assignments\Manifest.json"