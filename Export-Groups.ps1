
$Root = "C:\work\IntuneExport\India"

$Groups = Get-MgGroup -All

$Groups |
Select-Object `
DisplayName,
Description,
MailEnabled,
SecurityEnabled,
GroupTypes,
MembershipRule,
MembershipRuleProcessingState |
ConvertTo-Json -Depth 10 |
Out-File "$Root\Groups\Groups.json"

