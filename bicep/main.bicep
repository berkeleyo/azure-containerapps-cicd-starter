targetScope = 'resourceGroup'

@description('Environment name (e.g. dev, test, prod).')
param environmentName string

@description('Location for all resources.')
param location string = resourceGroup().location

@description('Base name for the Azure Container Registry.')
param acrName string = 'exampleacr'

@description('Tags to apply to resources.')
param tags object = {
  project: 'aca-cicd-starter'
  environment: environmentName
}

module registry './modules/registry.bicep' = {
  name: 'registry-${environmentName}'
  params: {
    location: location
    tags: tags
    acrName: acrName
  }
}

module env './modules/aca-environment.bicep' = {
  name: 'acaenv-${environmentName}'
  params: {
    location: location
    tags: tags
  }
}

module app './modules/aca-app.bicep' = {
  name: 'acaapp-${environmentName}'
  params: {
    location: location
    tags: tags
    environmentId: env.outputs.environmentId
    containerImage: '${acrName}.azurecr.io/aca-sample-api:dev-latest'
  }
}

output registryId string = registry.outputs.acrId
output containerAppsEnvironmentId string = env.outputs.environmentId
output containerAppName string = app.outputs.appName
