param location string = resourceGroup().location
param aksName string = 'aks-tier4'
param acrName string = 'acrtier4${uniqueString(resourceGroup().id)}'
param nodeCount int = 2

// -----------------------------
// ACR
// -----------------------------
resource acr 'Microsoft.ContainerRegistry/registries@2023-01-01-preview' = {
  name: acrName
  location: location
  sku: {
    name: 'Basic'
  }
  properties: {
    adminUserEnabled: false
  }
}

// -----------------------------
// AKS
// -----------------------------
resource aks 'Microsoft.ContainerService/managedClusters@2023-07-01' = {
  name: aksName
  location: location
  identity: {
    type: 'SystemAssigned'
  }
  properties: {
    dnsPrefix: 'aks-tier4-${uniqueString(resourceGroup().id)}'
    agentPoolProfiles: [
      {
        name: 'nodepool1'
        count: nodeCount
        vmSize: 'Standard_B4ms'
        osType: 'Linux'
        mode: 'System'
      }
    ]
    enableRBAC: true
    oidcIssuerProfile: {
      enabled: true
    }
  }
}

// -----------------------------
// Attach ACR to AKS
// -----------------------------
resource roleAssignment 'Microsoft.Authorization/roleAssignments@2022-04-01' = {
  name: guid(aks.id, acr.id, 'acrpull')
  scope: acr
  properties: {
    roleDefinitionId: subscriptionResourceId(
      'Microsoft.Authorization/roleDefinitions',
      '7f951dda-4ed3-4680-a7ca-43fe172d538d' // AcrPull
    )
    principalId: aks.identity.principalId
  }
}

output acrLoginServer string = acr.properties.loginServer
output aksNameOut string = aks.name
