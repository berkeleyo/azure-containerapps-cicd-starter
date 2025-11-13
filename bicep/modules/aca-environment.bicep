@description('Location for the Container Apps Environment.')
param location string

@description('Tags to apply.')
param tags object

resource env 'Microsoft.App/managedEnvironments@2023-05-01' = {
  name: 'acaenv-${location}-${uniqueString(resourceGroup().id)}'
  location: location
  tags: tags
  properties: {
    appLogsConfiguration: {
      destination: 'log-analytics'
      logAnalyticsConfiguration: {
        customerId: '00000000-0000-0000-0000-000000000000'
        sharedKey: 'PLACEHOLDER'
      }
    }
  }
}

output environmentId string = env.id
