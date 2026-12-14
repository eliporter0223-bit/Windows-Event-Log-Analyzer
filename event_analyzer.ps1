$maxEvents = 50

$events = Get-WinEvent -LogName System -MaxEvents $maxEvents

$importantEvents = $events | Where-Object {
    $_.LevelDisplayName -eq "Warning" -or $_.LevelDisplayName -eq "Error"
}

$warningCount = ($importantEvents | Where-Object {
    $_.LevelDisplayName -eq "Warning"
}).Count

$errorCount = ($importantEvents | Where-Object {
    $_.LevelDisplayName -eq "Error"
}).Count

$topEvents = $importantEvents |
    Group-Object Id |
    Sort-Object Count -Descending |
    Select-Object -First 5

if ($errorCount -gt 0) {
    $assessment = "High-risk system errors were detected and should be reviewed."
}
elseif ($warningCount -gt 0) {
    $assessment = "Warnings were detected. Review the listed events for possible issues."
}
else {
    $assessment = "No warnings or errors were detected in the latest scan."
}

Write-Host ""
Write-Host "WINDOWS EVENT LOG SUMMARY"
Write-Host "-------------------------"
Write-Host "Warnings: $warningCount"
Write-Host "Errors:   $errorCount"
Write-Host ""

Write-Host "Top Event IDs:"

$topEvents | ForEach-Object {
    Write-Host "Event ID $($_.Name): $($_.Count)"
}

Write-Host ""
Write-Host "Assessment: $assessment"
Write-Host ""

$importantEvents = $importantEvents | ForEach-Object {
    if ($_.LevelDisplayName -eq "Error") {
        $risk = "High"
    }
    else {
        $risk = "Medium"
    }

    [PSCustomObject]@{
        TimeCreated      = $_.TimeCreated
        Id               = $_.Id
        LevelDisplayName = $_.LevelDisplayName
        ProviderName     = $_.ProviderName
        Risk             = $risk
        Message          = $_.Message
    }
}

$importantEvents |
    Select-Object TimeCreated, Id, LevelDisplayName, ProviderName, Risk, Message

$timestamp = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"

$reportName = "event_report_$timestamp.csv"

$importantEvents |
    Select-Object TimeCreated, Id, LevelDisplayName, ProviderName, Risk, Message |
    Export-Csv -Path $reportName -NoTypeInformation

Write-Host ""
Write-Host "Report saved as: $reportName"