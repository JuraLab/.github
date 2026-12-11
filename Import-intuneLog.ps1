$LogFile = ".\Import.log"

function Write-Log {

    param(
        [string]$Message
    )

    $Timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

    "$Timestamp - $Message" |
        Out-File $LogFile -Append

    Write-Host $Message
}