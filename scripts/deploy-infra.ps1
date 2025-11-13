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
    Deploys Azure Container Apps infrastructure using Bicep.

.DESCRIPTION
    Thin wrapper around Azure CLI/PowerShell deployment commands.
    This script contains no real subscription IDs, tenant IDs, or secrets.
#>

Write-Host "== Deploying Azure Container Apps infra ==" -ForegroundColor Cyan
Write-Host "Environment : $EnvironmentName"
Write-Host "Location    : $Location"
Write-Host ""

if ($SubscriptionId) {
    Write-Host "Setting subscription context..."
    Set-AzContext -SubscriptionId $SubscriptionId | Out-Null
}

$resourceGroupName = "rg-aca-$EnvironmentName"

Write-Host "Ensuring resource group '$resourceGroupName' exists..."

$rg = Get-AzResourceGroup -Name $resourceGroupName -ErrorAction SilentlyContinue
if (-not $rg) {
    Write-Host "Creating resource group '$resourceGroupName' in '$Location'..."
    $rg = New-AzResourceGroup -Name $resourceGroupName -Location $Location
}

$deploymentName = "aca-$EnvironmentName-{0:yyyyMMddHHmmss}" -f (Get-Date)

Write-Host "Starting Bicep deployment '$deploymentName'..."

New-AzResourceGroupDeployment `
    -Name $deploymentName `
    -ResourceGroupName $resourceGroupName `
    -TemplateFile "./bicep/main.bicep" `
    -Verbose

Write-Host "Deployment requested. Check portal/activity log for details."
