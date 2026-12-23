# Opens sync.cmd every Sunday at 6 PM, or as soon as possible after a missed run.
# It still asks before committing. The window stays open if something fails.
# To remove it: Unregister-ScheduledTask -TaskName 'Dotfiles sync'
$ErrorActionPreference = 'Stop'
$sync = Join-Path $PSScriptRoot 'sync.cmd'
$action = New-ScheduledTaskAction -Execute 'cmd.exe' -Argument "/c `"`"$sync`" || pause`""
$trigger = New-ScheduledTaskTrigger -Weekly -DaysOfWeek Sunday -At 6pm
$settings = New-ScheduledTaskSettingsSet -StartWhenAvailable
Register-ScheduledTask -TaskName 'Dotfiles sync' -Action $action -Trigger $trigger -Settings $settings -Force | Out-Null
Write-Host 'Scheduled: Sundays at 6 PM.'
