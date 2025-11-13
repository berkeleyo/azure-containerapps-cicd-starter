param(
    [Parameter(Mandatory = $true)]
    [string]$EnvironmentName,

    [Parameter(Mandatory = $true)]
    [string]$ImageTag
)

<#
.SYNOPSIS
    Builds and pushes a container image to ACR for this pattern.

.DESCRIPTION
    Example only. Replace 'exampleacr.azurecr.io' and the docker context
    with your own values in a private fork.
#>

$acrName = "exampleacr"   # replace in private fork
$repoName = "aca-sample-api"

Write-Host "Building container image..." -ForegroundColor Cyan
docker build -t "$acrName.azurecr.io/$repoName:$ImageTag" .

Write-Host "Logging in to ACR (assumes az login done)..." -ForegroundColor Cyan
az acr login --name $acrName

Write-Host "Pushing image..." -ForegroundColor Cyan
docker push "$acrName.azurecr.io/$repoName:$ImageTag"
