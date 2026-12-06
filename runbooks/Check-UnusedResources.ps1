<#
.SYNOPSIS
    Identifies unattached managed disks and unassociated public IPs for FinOps cleanup.
#>
$unattachedDisks = Get-AzDisk | Where-Object { $null -eq $_.ManagedBy }
$unusedIps = Get-AzPublicIpAddress | Where-Object { $null -eq $_.IpConfiguration }

Write-Host "Unattached Managed Disks: $($unattachedDisks.Count)"
Write-Host "Unassociated Public IPs: $($unusedIps.Count)"
