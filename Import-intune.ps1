function Connect-IntuneClone {

    Connect-MgGraph `
        -UseDeviceCode `
        -Scopes @(
            "Group.ReadWrite.All",
            "DeviceManagementApps.ReadWrite.All",
            "DeviceManagementConfiguration.ReadWrite.All",
            "DeviceManagementManagedDevices.ReadWrite.All",
            "DeviceManagementServiceConfig.ReadWrite.All",
            "Directory.ReadWrite.All"
        )

    $Context = Get-MgContext

    Write-Host ""
    Write-Host "Connected Tenant:" $Context.TenantId -ForegroundColor Green
    Write-Host "Account:" $Context.Account -ForegroundColor Green
    Write-Host ""
}