param(
    [Parameter(Mandatory = $true)]
    [string]$EnvironmentName,

    [Parameter(Mandatory = $true)]
    [string]$Location,

    [Parameter(Mandatory = $false)]
    [string]$SubscriptionId
)

<#
.SYNOPSIS
    Removes non-production Azure Container Apps infrastructure.

.DESCRIPTION
    Deletes the resource group used for a given environment.
    Use carefully and avoid running against production environments.
#>

Write-Host "== Destroy Azure Container Apps infra ==" -ForegroundColor Yellow
Write-Host "Environment : $EnvironmentName"
Write-Host "Location    : $Location"
Write-Host ""

if ($SubscriptionId) {
    Set-AzContext -SubscriptionId $SubscriptionId | Out-Null
}

$resourceGroupName = "rg-aca-$EnvironmentName"

Write-Warning "You are about to delete resource group '$resourceGroupName'."
$confirmation = Read-Host "Type the resource group name to confirm"

if ($confirmation -ne $resourceGroupName) {
    Write-Host "Confirmation did not match. Aborting." -ForegroundColor Red
    exit 1
}

Remove-AzResourceGroup -Name $resourceGroupName -Force

Write-Host "Deletion requested. Monitor Azure portal for progress."
