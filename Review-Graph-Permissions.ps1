function Remove-GraphReadOnlyProperties {

    param(
        [object]$Object
    )

    $PropertiesToRemove = @(
        "id",
        "createdDateTime",
        "lastModifiedDateTime",
        "@odata.context"
    )

    foreach ($Property in $PropertiesToRemove)
    {
        if ($Object.PSObject.Properties[$Property])
        {
            $Object.PSObject.Properties.Remove($Property)
        }
    }

    return $Object
}