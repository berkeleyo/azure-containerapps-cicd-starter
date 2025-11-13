@description('Location for the Container App.')
param location string

@description('Tags to apply.')
param tags object

@description('ID of the Container Apps Environment.')
param environmentId string

@description('Container image to deploy.')
param containerImage string

resource app 'Microsoft.App/containerApps@2023-05-01' = {
  name: 'aca-sample-api'
  location: location
  tags: tags
  properties: {
    managedEnvironmentId: environmentId
    configuration: {
      ingress: {
        external: true
        targetPort: 80
      }
      registries: []
    }
    template: {
      containers: [
        {
          name: 'api'
          image: containerImage
          resources: {
            cpu: 0.5
            memory: '1Gi'
          }
        }
      ]
      scale: {
        minReplicas: 1
        maxReplicas: 3
      }
    }
  }
}

output appName string = app.name
