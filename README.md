# Windows Event Log Analyzer

A PowerShell-based Windows administration and security tool that analyzes recent System event logs, identifies warnings and errors, assigns simple risk levels, and exports timestamped reports.

## Features

- Reads Windows System event logs using PowerShell
- Filters Warning and Error events
- Counts total warnings and errors
- Shows the most common Event IDs
- Assigns simple risk levels
- Generates an overall assessment
- Displays event timestamps, IDs, providers, and messages
- Creates timestamped CSV reports
- Verified against Windows Event Viewer

## Technologies Used

- PowerShell
- Windows Event Viewer
- Get-WinEvent
- PowerShell pipelines
- Where-Object
- Group-Object
- Sort-Object
- PSCustomObject
- CSV reporting
- Git and GitHub

## How It Works

The script collects a set number of recent Windows System events.

It filters those events for:

- Warnings
- Errors

The script then summarizes the results by showing warning and error counts, the most common Event IDs, and a basic system assessment.

Each important event is assigned a simple risk level:

- Warning = Medium
- Error = High

The results are displayed in PowerShell and also exported to a timestamped CSV report.

## Example Output

```text
WINDOWS EVENT LOG SUMMARY
-------------------------
Warnings: 5
Errors:   0

Top Event IDs:
Event ID 701: 2
Event ID 134: 2
Event ID 10016: 1

Assessment: Warnings were detected. Review the listed events for possible issues.

Report saved as: event_report_2026-12-14_09-46-21.csv
```

## Event Viewer Verification

The PowerShell results were compared against Windows Event Viewer to verify that the script was reading the correct native Windows logs.

## Security Note

Raw CSV reports are excluded from GitHub because they may contain local usernames, computer names, event messages, and other system information.

## What I Learned

This project helped me practice Windows event log analysis, PowerShell pipelines, filtering, grouping, risk classification, CSV reporting, troubleshooting, and validating automated results against Event Viewer.