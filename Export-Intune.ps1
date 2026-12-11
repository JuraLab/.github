Connect-MgGraph `
-Scopes `
Group.Read.All,
DeviceManagementConfiguration.Read.All,
DeviceManagementManagedDevices.Read.All,
DeviceManagementApps.Read.All

$Root = "C:\work\IntuneExport\India"

New-Item $Root -ItemType Directory -Force | Out-Null

$Folders = @(
"Groups",
"Policies",
"Assignments"
)

$Folders | ForEach-Object {

    New-Item "$Root\$_" `
    -ItemType Directory `
    -Force | Out-Null
}