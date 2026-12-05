Windows PowerShell 5.1
Copyright (C) Microsoft Corporation. All rights reserved.

PS C:\WINDOWS\System32> docker start clinvar-worker
clinvar-worker
PS C:\WINDOWS\System32> docker logs --since (docker inspect --format '{{.State.StartedAt}}' clinvar-worker) --tail 40 clinvar-worker
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
API request failed (attempt 1/4): ('Connection aborted.', RemoteDisconnected('Remote end closed connection without response')). Retrying in 5 seconds...
PS C:\WINDOWS\System32> docker ps -a --filter "name=clinvar-worker"
CONTAINER ID   IMAGE              COMMAND                  CREATED          STATUS         PORTS     NAMES
e00b32c5afd1   clinvar-pipeline   "python -u ClinVar_P…"   31 minutes ago   Up 6 minutes             clinvar-worker
PS C:\WINDOWS\System32> docker logs --tail 15 --follow clinvar-worker
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
API request failed (attempt 1/4): ('Connection aborted.', RemoteDisconnected('Remote end closed connection without response')). Retrying in 5 seconds...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
[2026-11-24T16:26:15.918251+00:00] NEW_RECORD: 5043387
[2026-11-24T16:26:17.725514+00:00] NEW_RECORD: 5043396
[2026-11-24T16:26:23.568258+00:00] NEW_RECORD: 5043398
[2026-11-24T16:26:35.980577+00:00] NEW_RECORD: 5042872
[2026-11-24T16:26:49.532051+00:00] NEW_RECORD: 5043256
[2026-11-24T16:27:03.387456+00:00] NEW_RECORD: 5043257
[2026-11-24T16:27:10.452306+00:00] NEW_RECORD: 5043316
PS C:\WINDOWS\System32> docker exec clinvar-worker python -c "import requests; r=requests.get('https://eutils.ncbi.nlm.nih.gov/entrez/eutils/esearch.fcgi', params={'db':'clinvar','term':'BRCA1','retmode':'json','retmax':0}, timeout=20); print('HTTP', r.status_code); print(r.text[:200])"
HTTP 200
{"header":{"type":"esearch","version":"0.3"},"esearchresult":{"count":"85661","retmax":"0","retstart":"0","idlist":[],"translationset":[],"translationstack":[{"term":"BRCA1[All Fields]","field":"All F
PS C:\WINDOWS\System32> docker logs --tail 8 --timestamps clinvar-worker
2026-11-24T16:26:15.918763661Z [2026-11-24T16:26:15.918251+00:00] NEW_RECORD: 5043387
2026-11-24T16:26:17.725892281Z [2026-11-24T16:26:17.725514+00:00] NEW_RECORD: 5043396
2026-11-24T16:26:23.568659345Z [2026-11-24T16:26:23.568258+00:00] NEW_RECORD: 5043398
2026-11-24T16:26:35.981580108Z [2026-11-24T16:26:35.980577+00:00] NEW_RECORD: 5042872
2026-11-24T16:26:49.532407018Z [2026-11-24T16:26:49.532051+00:00] NEW_RECORD: 5043256
2026-11-24T16:27:03.387858506Z [2026-11-24T16:27:03.387456+00:00] NEW_RECORD: 5043257
2026-11-24T16:27:10.452623941Z [2026-11-24T16:27:10.452306+00:00] NEW_RECORD: 5043316
2026-11-24T16:28:06.039804961Z API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://eutils.ncbi.nlm.nih.gov/entrez/eutils/esummary.fcgi?db=gene&id=107548109&retmode=json. Retrying in 5 seconds...
PS C:\WINDOWS\System32> docker exec -it clinvar-sql /opt/mssql-tools18/bin/sqlcmd -S tcp:clinvar-depi.database.windows.net,1433 -d depi_genomics -U clinvar_app -Q "SELECT DB_NAME() AS database_name, USER_NAME() AS database_user;"
Password:
database_name                                                                                                                    database_user
-------------------------------------------------------------------------------------------------------------------------------- --------------------------------------------------------------------------------------------------------------------------------
depi_genomics                                                                                                                    clinvar_app

(1 rows affected)

What's next:
    Try Docker Debug for seamless, persistent debugging tools in any container or image → docker debug clinvar-sql
    Learn more at https://docs.docker.com/go/debug-cli/
PS C:\WINDOWS\System32> docker tag clinvar-pipeline:latest clinvardepi-fygqbucbbec8cbee.azurecr.io/clinvar-pipeline:latest
PS C:\WINDOWS\System32> az --version
az : The term 'az' is not recognized as the name of a cmdlet, function, script file, or operable program. Check the spelling of the
name, or if a path was included, verify that the path is correct and try again.
At line:1 char:1
+ az --version
+ ~~
    + CategoryInfo          : ObjectNotFound: (az:String) [], CommandNotFoundException
    + FullyQualifiedErrorId : CommandNotFoundException

PS C:\WINDOWS\System32>











                        winget install --exact --id Microsoft.AzureCLI
The `msstore` source requires that you view the following agreements before using.
Terms of Transaction: https://aka.ms/microsoft-store-terms-of-transaction
The source requires the current machine's 2-letter geographic region to be sent to the backend service to function properly (ex. "US").

Do you agree to all the source agreements terms?
[Y] Yes  [N] No: Y
Found Microsoft Azure CLI [Microsoft.AzureCLI] Version 2.93.0
This application is licensed to you by its owner.
Microsoft is not responsible for, nor does it grant any licenses to, third-party packages.
Downloading https://azcliprod.blob.core.windows.net/msi/azure-cli-2.93.0-x64.msi
  ██████████████████████████████  67.7 MB / 67.7 MB
Successfully verified installer hash
Starting package install...
Successfully installed
Notes: Winget installs the 64-bit CLI on 64-bit OS by default now. If you have used the 32-bit CLI before, please follow this guide to migrate to 64-bit version: https://learn.microsoft.com/cli/azure/install-azure-cli-windows#migrate-to-64-bit-azure-cli

PS C:\WINDOWS\System32> az --version
az : The term 'az' is not recognized as the name of a cmdlet, function, script file, or operable program. Check the spelling of the
name, or if a path was included, verify that the path is correct and try again.
At line:1 char:1
+ az --version
+ ~~
    + CategoryInfo          : ObjectNotFound: (az:String) [], CommandNotFoundException
    + FullyQualifiedErrorId : CommandNotFoundException

PS C:\WINDOWS\System32> winget list --id Microsoft.AzureCLI --exact
Name                         Id                 Version Source
---------------------------------------------------------------
Microsoft Azure CLI (64-bit) Microsoft.AzureCLI 2.93.0  winget
PS C:\WINDOWS\System32> & "$env:ProgramFiles\Microsoft SDKs\Azure\CLI2\wbin\az.cmd" --version
azure-cli                         2.93.0

core                              2.93.0
telemetry                          1.1.0

Dependencies:
msal                              1.39.0
azure-mgmt-resource               24.0.0

Python location 'C:\Program Files\Microsoft SDKs\Azure\CLI2\python.exe'
Config directory 'C:\Users\Mohanad\.azure'
Extensions directory 'C:\Users\Mohanad\.azure\cliextensions'

Python (Windows) 3.14.10 (tags/v3.14.10:b703b2c, Oct 25 2026, 17:36:52) [MSC v.1944 64 bit (AMD64)]

Legal docs and information: aka.ms/AzureCliLegal


Your CLI is up-to-date.
PS C:\WINDOWS\System32> & "$env:ProgramFiles\Microsoft SDKs\Azure\CLI2\wbin\az.cmd" login
Select the account you want to log in with. For more information on login with Azure CLI, see https://go.microsoft.com/fwlink/?linkid=2271136

Retrieving tenants and subscriptions for the selection...

[Tenant and subscription selection]

No     Subscription name    Subscription ID                       Tenant
-----  -------------------  ------------------------------------  -------------------------------
[1] *  Azure for Students   4ff71c13-a8e2-44a7-b3ad-2565bb31e206  Egypt University of Informatics

The default is marked with an *; the default tenant is 'Egypt University of Informatics' and subscription is 'Azure for Students' (4ff71c13-a8e2-44a7-b3ad-2565bb31e206).

Select a subscription and tenant (Type a number or Enter for no changes):

Tenant: Egypt University of Informatics
Subscription: Azure for Students (4ff71c13-a8e2-44a7-b3ad-2565bb31e206)

[Announcements]
With the new Azure CLI login experience, you can select the subscription you want to use more easily. Learn more about it and its configuration at https://go.microsoft.com/fwlink/?linkid=2271236

If you encounter any problem, please open an issue at https://aka.ms/azclibug

[Warning] The login output has been updated. Please be aware that it no longer displays the full list of available subscriptions by default.

PS C:\WINDOWS\System32> & "$env:ProgramFiles\Microsoft SDKs\Azure\CLI2\wbin\az.cmd" acr login --name clinvardepi
Login Succeeded
PS C:\WINDOWS\System32> docker push clinvardepi-fygqbucbbec8cbee.azurecr.io/clinvar-pipeline:latest
The push refers to repository [clinvardepi-fygqbucbbec8cbee.azurecr.io/clinvar-pipeline]
38f2d47d8c02: Pushing [==================================================>]  3.341MB/3.341MB
4d893f2318f8: Pushed
44136fa355b3: Pushed
b1dd3d113aab: Pushing [======>                                            ]  3.801MB/28.25MB
35c1cb66845b: Pushing [===============>                                   ]  4.227MB/13.68MB
700042941e8d: Pushed
7c9295c4f8c4: Pushed
ebdacafa5b15: Pushed
5c5a27274e12: Pushed
35ea0c0addf2: Pushing [==>                                                ]   4.62MB/94.06MB
21c11970cc39: Pushed
failed to copy: failed to do request: Put "https://clinvardepi-fygqbucbbec8cbee.azurecr.io/v2/clinvar-pipeline/blobs/uploads/a8191516-4656-4eea-9ab2-b42369500c0e?_nouploadcache=false&_state=YOit-r_5AN7SnGTxFzQKCqNjgNyB55gQGXy91rT2-N57Ik5hbWUiOiJjbGludmFyLXBpcGVsaW5lIiwiVVVJRCI6ImE4MTkxNTE2LTQ2NTYtNGVlYS05YWIyLWI0MjM2OTUwMGMwZSIsIk9mZnNldCI6MCwiU3RhcnRlZEF0IjoiMjAyNi0xMS0yNFQyMDowMTo0MC43NjgyOTUxMjZaIn0%3D&digest=sha256%3A35ea0c0addf26e410f444909e9da671931ed0a06229ac8e4a74305eb03e28b18": write tcp 192.168.65.3:58652->192.168.65.1:3128: use of closed network connection
PS C:\WINDOWS\System32> docker push clinvardepi-fygqbucbbec8cbee.azurecr.io/clinvar-pipeline:latest
The push refers to repository [clinvardepi-fygqbucbbec8cbee.azurecr.io/clinvar-pipeline]
38f2d47d8c02: Pushing [==================================================>]  3.341MB/3.341MB
4d893f2318f8: Already exists
44136fa355b3: Already exists
b1dd3d113aab: Pushing [=======>                                           ]  4.424MB/28.25MB
35c1cb66845b: Pushing [===============>                                   ]  4.325MB/13.68MB
700042941e8d: Layer already exists
7c9295c4f8c4: Layer already exists
ebdacafa5b15: Layer already exists
5c5a27274e12: Layer already exists
35ea0c0addf2: Pushing [==>                                                ]   4.03MB/94.06MB
21c11970cc39: Layer already exists
failed to copy: failed to do request: Put "https://clinvardepi-fygqbucbbec8cbee.azurecr.io/v2/clinvar-pipeline/blobs/uploads/5f4362d7-54f9-43ae-b9d5-729ab4ad8ee4?_nouploadcache=false&_state=6neeG844Om_cHOkDGeJoUJZBNIBaPU_RIkpt9vZ3mcZ7Ik5hbWUiOiJjbGludmFyLXBpcGVsaW5lIiwiVVVJRCI6IjVmNDM2MmQ3LTU0ZjktNDNhZS1iOWQ1LTcyOWFiNGFkOGVlNCIsIk9mZnNldCI6MCwiU3RhcnRlZEF0IjoiMjAyNi0xMS0yNFQyMDoxMjo0MS43OTc2MzI2N1oifQ%3D%3D&digest=sha256%3Ab1dd3d113aab1041fd80cc61d9db7ffbc058f756bf46fc149a0d9aa8b85935f4": write tcp 192.168.65.3:38980->192.168.65.1:3128: write: broken pipe
PS C:\WINDOWS\System32> docker push clinvardepi-fygqbucbbec8cbee.azurecr.io/clinvar-pipeline:latest
The push refers to repository [clinvardepi-fygqbucbbec8cbee.azurecr.io/clinvar-pipeline]
4d893f2318f8: Already exists
38f2d47d8c02: Pushed
b1dd3d113aab: Pushed
44136fa355b3: Already exists
35c1cb66845b: Pushed
700042941e8d: Layer already exists
ebdacafa5b15: Layer already exists
7c9295c4f8c4: Layer already exists
5c5a27274e12: Layer already exists
35ea0c0addf2: Pushed
21c11970cc39: Layer already exists
latest: digest: sha256:a45207115ab6c1423b257a61b95743712d9f6fa645a3366ce88b9e4e38174ccd size: 856
PS C:\WINDOWS\System32> & "$env:ProgramFiles\Microsoft SDKs\Azure\CLI2\wbin\az.cmd" identity create --name clinvar-worker-id --resource-group rg-clinvar-depi --location denmarkeast --query name -o tsv
Resource provider 'Microsoft.ManagedIdentity' used by this operation is not registered. We are registering for you.
Registration succeeded.
clinvar-worker-id
PS C:\WINDOWS\System32> $azCli = "$env:ProgramFiles\Microsoft SDKs\Azure\CLI2\wbin\az.cmd"
PS C:\WINDOWS\System32> $workerId = & $azCli identity show --name clinvar-worker-id --resource-group rg-clinvar-depi --query principalId -o tsv
PS C:\WINDOWS\System32> $registryId = & $azCli acr show --name clinvardepi --resource-group rg-clinvar-depi --query id -o tsv
PS C:\WINDOWS\System32> if ($workerId -and $registryId) {
>>     & $azCli role assignment create --assignee-object-id $workerId --assignee-principal-type ServicePrincipal --role AcrPull --scope $registryId --query roleDefinitionName -o tsv
>> }
PS C:\WINDOWS\System32> $azCli = "$env:ProgramFiles\Microsoft SDKs\Azure\CLI2\wbin\az.cmd"
PS C:\WINDOWS\System32> $workerId = & $azCli identity show --name clinvar-worker-id --resource-group rg-clinvar-depi --query principalId -o tsv
PS C:\WINDOWS\System32> $registryId = & $azCli acr show --name clinvardepi --resource-group rg-clinvar-depi --query id -o tsv
PS C:\WINDOWS\System32> if ($workerId -and $registryId) {
>>     & $azCli role assignment create --assignee-object-id $workerId --assignee-principal-type ServicePrincipal --role AcrPull --scope $registryId --query roleDefinitionName -o tsv
>> }
AcrPull
PS C:\WINDOWS\System32> & $azCli provider show --namespace Microsoft.ContainerInstance --query "resourceTypes[?resourceType=='containerGroups'].locations[]" -o tsv | Where-Object { $_ -in @('Denmark East', 'Switzerland North', 'Spain Central', 'Germany West Central', 'Belgium Central') }
Belgium Central
Denmark East
Germany West Central
Spain Central
Switzerland North
PS C:\WINDOWS\System32> & $azCli provider show --namespace Microsoft.ContainerInstance --query registrationState -o tsv
NotRegistered
PS C:\WINDOWS\System32> & $azCli provider register --namespace Microsoft.ContainerInstance --wait --query registrationState -o tsv
PS C:\WINDOWS\System32> & $azCli provider show --namespace Microsoft.ContainerInstance --query registrationState -o tsv
Registered
PS C:\WINDOWS\System32> $azureSqlPassword = Read-Host "Enter the Azure SQL password for clinvar_app" -AsSecureString
Enter the Azure SQL password for clinvar_app: ********
PS C:\WINDOWS\System32> $workerIdentityResourceId = & $azCli identity show --resource-group rg-clinvar-depi --name clinvar-worker-id --query id -o tsv
PS C:\WINDOWS\System32> if ($LASTEXITCODE -eq 0 -and $workerIdentityResourceId) { Write-Host "Identity ready" }
Identity ready
PS C:\WINDOWS\System32> & {
>>     $ErrorActionPreference = 'Stop'
>>     $subscriptionId = & $azCli account show --query id -o tsv
>>     $token = & $azCli account get-access-token --resource https://management.azure.com/ --query accessToken -o tsv
>>     if (-not $subscriptionId -or -not $token -or -not $workerIdentityResourceId -or -not $azureSqlPassword) {
>>         throw 'Missing session settings. Keep this PowerShell window open.'
>>     }
>>
>>     $registry = 'clinvardepi-fygqbucbbec8cbee.azurecr.io'
>>     $identityMap = @{}
>>     $identityMap[$workerIdentityResourceId] = @{}
>>
>>     $settings = @(
>>         @{ name = 'SQL_SERVER'; value = 'clinvar-depi.database.windows.net,1433' }
>>         @{ name = 'SQL_DATABASE'; value = 'depi_genomics' }
>>         @{ name = 'SQL_SCHEMA'; value = 'genetic_variants' }
>>         @{ name = 'SQL_TRUSTED_CONNECTION'; value = 'no' }
>>         @{ name = 'SQL_USERNAME'; value = 'clinvar_app' }
>>         @{ name = 'SQL_PASSWORD'; secureValue = [System.Net.NetworkCredential]::new('', $azureSqlPassword).Password }
>>         @{ name = 'SQL_ENCRYPT'; value = 'yes' }
>>         @{ name = 'SQL_TRUST_SERVER_CERTIFICATE'; value = 'no' }
>>     )
>>
>>     $body = @{
>>         location = 'denmarkeast'
>>         identity = @{ type = 'UserAssigned'; userAssignedIdentities = $identityMap }
>>         properties = @{
>>             osType = 'Linux'
>>             restartPolicy = 'Never'
>>             imageRegistryCredentials = @(
>>                 @{ server = $registry; identity = $workerIdentityResourceId }
>>             )
>>             containers = @(
>>                 @{
>>                     name = 'clinvar-worker'
>>                     properties = @{
>>                         image = "$registry/clinvar-pipeline:latest"
>>                         environmentVariables = $settings
>>                         resources = @{ requests = @{ cpu = 1; memoryInGB = 1.5 } }
>>                     }
>>                 }
>>             )
>>         }
>>     }
>>
>>     $url = "https://management.azure.com/subscriptions/$subscriptionId/resourceGroups/rg-clinvar-depi/providers/Microsoft.ContainerInstance/containerGroups/clinvar-worker?api-version=2023-05-01"
>>     $result = Invoke-RestMethod -Method Put -Uri $url -Headers @{ Authorization = "Bearer $token" } -ContentType 'application/json' -Body ($body | ConvertTo-Json -Depth 12)
>>     Write-Host "Azure deployment state: $($result.properties.provisioningState)"
>> }
Azure deployment state: Pending
PS C:\WINDOWS\System32> & $azCli container show --resource-group rg-clinvar-depi --name clinvar-worker --query "{Deployment:provisioningState,Container:containers[0].instanceView.currentState.state}" --output table
Deployment    Container
------------  -----------
Succeeded     Running
PS C:\WINDOWS\System32> & $azCli container logs --resource-group rg-clinvar-depi --name clinvar-worker | Select-Object -Last 10
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...

PS C:\WINDOWS\System32> & $azCli container logs --resource-group rg-clinvar-depi --name clinvar-worker | Select-Object -Last 10
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...

PS C:\WINDOWS\System32> & $azCli container logs --resource-group rg-clinvar-depi --name clinvar-worker --follow
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). RDatabase ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). RDatabase ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). RetrDatabase ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). RetrDatabase ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
[2026-11-24T21:04:38.524330+00:00] NEW_RECORD: 5042713
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
[2026-11-24T21:04:38.524330+00:00] NEW_RECORD: 5042713
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
[2026-11-24T21:04:38.524330+00:00] NEW_RECORD: 5042713
[2026-11-24T21:04:44.017631+00:00] NEW_RECORD: 5042666
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
[2026-11-24T21:04:38.524330+00:00] NEW_RECORD: 5042713
[2026-11-24T21:04:44.017631+00:00] NEW_RECORD: 5042666
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
[2026-11-24T21:04:38.524330+00:00] NEW_RECORD: 5042713
[2026-11-24T21:04:44.017631+00:00] NEW_RECORD: 5042666
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
[2026-11-24T21:04:38.524330+00:00] NEW_RECORD: 5042713
[2026-11-24T21:04:44.017631+00:00] NEW_RECORD: 5042666
[2026-11-24T21:04:49.760897+00:00] NEW_RECORD: 5042667
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
[2026-11-24T21:04:38.524330+00:00] NEW_RECORD: 5042713
[2026-11-24T21:04:44.017631+00:00] NEW_RECORD: 5042666
[2026-11-24T21:04:49.760897+00:00] NEW_RECORD: 5042667
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
[2026-11-24T21:04:38.524330+00:00] NEW_RECORD: 5042713
[2026-11-24T21:04:44.017631+00:00] NEW_RECORD: 5042666
[2026-11-24T21:04:49.760897+00:00] NEW_RECORD: 5042667
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
[2026-11-24T21:04:38.524330+00:00] NEW_RECORD: 5042713
[2026-11-24T21:04:44.017631+00:00] NEW_RECORD: 5042666
[2026-11-24T21:04:49.760897+00:00] NEW_RECORD: 5042667
[2026-11-24T21:04:55.389807+00:00] NEW_RECORD: 5042665
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
[2026-11-24T21:04:38.524330+00:00] NEW_RECORD: 5042713
[2026-11-24T21:04:44.017631+00:00] NEW_RECORD: 5042666
[2026-11-24T21:04:49.760897+00:00] NEW_RECORD: 5042667
[2026-11-24T21:04:55.389807+00:00] NEW_RECORD: 5042665
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
[2026-11-24T21:04:38.524330+00:00] NEW_RECORD: 5042713
[2026-11-24T21:04:44.017631+00:00] NEW_RECORD: 5042666
[2026-11-24T21:04:49.760897+00:00] NEW_RECORD: 5042667
[2026-11-24T21:04:55.389807+00:00] NEW_RECORD: 5042665
[2026-11-24T21:05:00.905018+00:00] NEW_RECORD: 5042664
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
[2026-11-24T21:04:38.524330+00:00] NEW_RECORD: 5042713
[2026-11-24T21:04:44.017631+00:00] NEW_RECORD: 5042666
[2026-11-24T21:04:49.760897+00:00] NEW_RECORD: 5042667
[2026-11-24T21:04:55.389807+00:00] NEW_RECORD: 5042665
[2026-11-24T21:05:00.905018+00:00] NEW_RECORD: 5042664
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
[2026-11-24T21:04:38.524330+00:00] NEW_RECORD: 5042713
[2026-11-24T21:04:44.017631+00:00] NEW_RECORD: 5042666
[2026-11-24T21:04:49.760897+00:00] NEW_RECORD: 5042667
[2026-11-24T21:04:55.389807+00:00] NEW_RECORD: 5042665
[2026-11-24T21:05:00.905018+00:00] NEW_RECORD: 5042664
[2026-11-24T21:05:06.237108+00:00] NEW_RECORD: 5042663
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
[2026-11-24T21:04:38.524330+00:00] NEW_RECORD: 5042713
[2026-11-24T21:04:44.017631+00:00] NEW_RECORD: 5042666
[2026-11-24T21:04:49.760897+00:00] NEW_RECORD: 5042667
[2026-11-24T21:04:55.389807+00:00] NEW_RECORD: 5042665
[2026-11-24T21:05:00.905018+00:00] NEW_RECORD: 5042664
[2026-11-24T21:05:06.237108+00:00] NEW_RECORD: 5042663
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
[2026-11-24T21:04:38.524330+00:00] NEW_RECORD: 5042713
[2026-11-24T21:04:44.017631+00:00] NEW_RECORD: 5042666
[2026-11-24T21:04:49.760897+00:00] NEW_RECORD: 5042667
[2026-11-24T21:04:55.389807+00:00] NEW_RECORD: 5042665
[2026-11-24T21:05:00.905018+00:00] NEW_RECORD: 5042664
[2026-11-24T21:05:06.237108+00:00] NEW_RECORD: 5042663
[2026-11-24T21:05:11.968012+00:00] NEW_RECORD: 5042661
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
[2026-11-24T21:04:38.524330+00:00] NEW_RECORD: 5042713
[2026-11-24T21:04:44.017631+00:00] NEW_RECORD: 5042666
[2026-11-24T21:04:49.760897+00:00] NEW_RECORD: 5042667
[2026-11-24T21:04:55.389807+00:00] NEW_RECORD: 5042665
[2026-11-24T21:05:00.905018+00:00] NEW_RECORD: 5042664
[2026-11-24T21:05:06.237108+00:00] NEW_RECORD: 5042663
[2026-11-24T21:05:11.968012+00:00] NEW_RECORD: 5042661
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
[2026-11-24T21:04:38.524330+00:00] NEW_RECORD: 5042713
[2026-11-24T21:04:44.017631+00:00] NEW_RECORD: 5042666
[2026-11-24T21:04:49.760897+00:00] NEW_RECORD: 5042667
[2026-11-24T21:04:55.389807+00:00] NEW_RECORD: 5042665
[2026-11-24T21:05:00.905018+00:00] NEW_RECORD: 5042664
[2026-11-24T21:05:06.237108+00:00] NEW_RECORD: 5042663
[2026-11-24T21:05:11.968012+00:00] NEW_RECORD: 5042661
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
[2026-11-24T21:04:38.524330+00:00] NEW_RECORD: 5042713
[2026-11-24T21:04:44.017631+00:00] NEW_RECORD: 5042666
[2026-11-24T21:04:49.760897+00:00] NEW_RECORD: 5042667
[2026-11-24T21:04:55.389807+00:00] NEW_RECORD: 5042665
[2026-11-24T21:05:00.905018+00:00] NEW_RECORD: 5042664
[2026-11-24T21:05:06.237108+00:00] NEW_RECORD: 5042663
[2026-11-24T21:05:11.968012+00:00] NEW_RECORD: 5042661
[2026-11-24T21:05:17.358535+00:00] NEW_RECORD: 5042662
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
[2026-11-24T21:04:38.524330+00:00] NEW_RECORD: 5042713
[2026-11-24T21:04:44.017631+00:00] NEW_RECORD: 5042666
[2026-11-24T21:04:49.760897+00:00] NEW_RECORD: 5042667
[2026-11-24T21:04:55.389807+00:00] NEW_RECORD: 5042665
[2026-11-24T21:05:00.905018+00:00] NEW_RECORD: 5042664
[2026-11-24T21:05:06.237108+00:00] NEW_RECORD: 5042663
[2026-11-24T21:05:11.968012+00:00] NEW_RECORD: 5042661
[2026-11-24T21:05:17.358535+00:00] NEW_RECORD: 5042662
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
[2026-11-24T21:04:38.524330+00:00] NEW_RECORD: 5042713
[2026-11-24T21:04:44.017631+00:00] NEW_RECORD: 5042666
[2026-11-24T21:04:49.760897+00:00] NEW_RECORD: 5042667
[2026-11-24T21:04:55.389807+00:00] NEW_RECORD: 5042665
[2026-11-24T21:05:00.905018+00:00] NEW_RECORD: 5042664
[2026-11-24T21:05:06.237108+00:00] NEW_RECORD: 5042663
[2026-11-24T21:05:11.968012+00:00] NEW_RECORD: 5042661
[2026-11-24T21:05:17.358535+00:00] NEW_RECORD: 5042662
[2026-11-24T21:05:23.051742+00:00] NEW_RECORD: 5042656
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
[2026-11-24T21:04:38.524330+00:00] NEW_RECORD: 5042713
[2026-11-24T21:04:44.017631+00:00] NEW_RECORD: 5042666
[2026-11-24T21:04:49.760897+00:00] NEW_RECORD: 5042667
[2026-11-24T21:04:55.389807+00:00] NEW_RECORD: 5042665
[2026-11-24T21:05:00.905018+00:00] NEW_RECORD: 5042664
[2026-11-24T21:05:06.237108+00:00] NEW_RECORD: 5042663
[2026-11-24T21:05:11.968012+00:00] NEW_RECORD: 5042661
[2026-11-24T21:05:17.358535+00:00] NEW_RECORD: 5042662
[2026-11-24T21:05:23.051742+00:00] NEW_RECORD: 5042656
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
[2026-11-24T21:04:38.524330+00:00] NEW_RECORD: 5042713
[2026-11-24T21:04:44.017631+00:00] NEW_RECORD: 5042666
[2026-11-24T21:04:49.760897+00:00] NEW_RECORD: 5042667
[2026-11-24T21:04:55.389807+00:00] NEW_RECORD: 5042665
[2026-11-24T21:05:00.905018+00:00] NEW_RECORD: 5042664
[2026-11-24T21:05:06.237108+00:00] NEW_RECORD: 5042663
[2026-11-24T21:05:11.968012+00:00] NEW_RECORD: 5042661
[2026-11-24T21:05:17.358535+00:00] NEW_RECORD: 5042662
[2026-11-24T21:05:23.051742+00:00] NEW_RECORD: 5042656
[2026-11-24T21:05:28.394134+00:00] NEW_RECORD: 5042657
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
[2026-11-24T21:04:38.524330+00:00] NEW_RECORD: 5042713
[2026-11-24T21:04:44.017631+00:00] NEW_RECORD: 5042666
[2026-11-24T21:04:49.760897+00:00] NEW_RECORD: 5042667
[2026-11-24T21:04:55.389807+00:00] NEW_RECORD: 5042665
[2026-11-24T21:05:00.905018+00:00] NEW_RECORD: 5042664
[2026-11-24T21:05:06.237108+00:00] NEW_RECORD: 5042663
[2026-11-24T21:05:11.968012+00:00] NEW_RECORD: 5042661
[2026-11-24T21:05:17.358535+00:00] NEW_RECORD: 5042662
[2026-11-24T21:05:23.051742+00:00] NEW_RECORD: 5042656
[2026-11-24T21:05:28.394134+00:00] NEW_RECORD: 5042657
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
[2026-11-24T21:04:38.524330+00:00] NEW_RECORD: 5042713
[2026-11-24T21:04:44.017631+00:00] NEW_RECORD: 5042666
[2026-11-24T21:04:49.760897+00:00] NEW_RECORD: 5042667
[2026-11-24T21:04:55.389807+00:00] NEW_RECORD: 5042665
[2026-11-24T21:05:00.905018+00:00] NEW_RECORD: 5042664
[2026-11-24T21:05:06.237108+00:00] NEW_RECORD: 5042663
[2026-11-24T21:05:11.968012+00:00] NEW_RECORD: 5042661
[2026-11-24T21:05:17.358535+00:00] NEW_RECORD: 5042662
[2026-11-24T21:05:23.051742+00:00] NEW_RECORD: 5042656
[2026-11-24T21:05:28.394134+00:00] NEW_RECORD: 5042657
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
[2026-11-24T21:04:38.524330+00:00] NEW_RECORD: 5042713
[2026-11-24T21:04:44.017631+00:00] NEW_RECORD: 5042666
[2026-11-24T21:04:49.760897+00:00] NEW_RECORD: 5042667
[2026-11-24T21:04:55.389807+00:00] NEW_RECORD: 5042665
[2026-11-24T21:05:00.905018+00:00] NEW_RECORD: 5042664
[2026-11-24T21:05:06.237108+00:00] NEW_RECORD: 5042663
[2026-11-24T21:05:11.968012+00:00] NEW_RECORD: 5042661
[2026-11-24T21:05:17.358535+00:00] NEW_RECORD: 5042662
[2026-11-24T21:05:23.051742+00:00] NEW_RECORD: 5042656
[2026-11-24T21:05:28.394134+00:00] NEW_RECORD: 5042657
[2026-11-24T21:05:33.882502+00:00] NEW_RECORD: 5042658
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
[2026-11-24T21:04:38.524330+00:00] NEW_RECORD: 5042713
[2026-11-24T21:04:44.017631+00:00] NEW_RECORD: 5042666
[2026-11-24T21:04:49.760897+00:00] NEW_RECORD: 5042667
[2026-11-24T21:04:55.389807+00:00] NEW_RECORD: 5042665
[2026-11-24T21:05:00.905018+00:00] NEW_RECORD: 5042664
[2026-11-24T21:05:06.237108+00:00] NEW_RECORD: 5042663
[2026-11-24T21:05:11.968012+00:00] NEW_RECORD: 5042661
[2026-11-24T21:05:17.358535+00:00] NEW_RECORD: 5042662
[2026-11-24T21:05:23.051742+00:00] NEW_RECORD: 5042656
[2026-11-24T21:05:28.394134+00:00] NEW_RECORD: 5042657
[2026-11-24T21:05:33.882502+00:00] NEW_RECORD: 5042658
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
[2026-11-24T21:04:38.524330+00:00] NEW_RECORD: 5042713
[2026-11-24T21:04:44.017631+00:00] NEW_RECORD: 5042666
[2026-11-24T21:04:49.760897+00:00] NEW_RECORD: 5042667
[2026-11-24T21:04:55.389807+00:00] NEW_RECORD: 5042665
[2026-11-24T21:05:00.905018+00:00] NEW_RECORD: 5042664
[2026-11-24T21:05:06.237108+00:00] NEW_RECORD: 5042663
[2026-11-24T21:05:11.968012+00:00] NEW_RECORD: 5042661
[2026-11-24T21:05:17.358535+00:00] NEW_RECORD: 5042662
[2026-11-24T21:05:23.051742+00:00] NEW_RECORD: 5042656
[2026-11-24T21:05:28.394134+00:00] NEW_RECORD: 5042657
[2026-11-24T21:05:33.882502+00:00] NEW_RECORD: 5042658
[2026-11-24T21:05:39.569131+00:00] NEW_RECORD: 5042659
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
[2026-11-24T21:04:38.524330+00:00] NEW_RECORD: 5042713
[2026-11-24T21:04:44.017631+00:00] NEW_RECORD: 5042666
[2026-11-24T21:04:49.760897+00:00] NEW_RECORD: 5042667
[2026-11-24T21:04:55.389807+00:00] NEW_RECORD: 5042665
[2026-11-24T21:05:00.905018+00:00] NEW_RECORD: 5042664
[2026-11-24T21:05:06.237108+00:00] NEW_RECORD: 5042663
[2026-11-24T21:05:11.968012+00:00] NEW_RECORD: 5042661
[2026-11-24T21:05:17.358535+00:00] NEW_RECORD: 5042662
[2026-11-24T21:05:23.051742+00:00] NEW_RECORD: 5042656
[2026-11-24T21:05:28.394134+00:00] NEW_RECORD: 5042657
[2026-11-24T21:05:33.882502+00:00] NEW_RECORD: 5042658
[2026-11-24T21:05:39.569131+00:00] NEW_RECORD: 5042659
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
[2026-11-24T21:04:38.524330+00:00] NEW_RECORD: 5042713
[2026-11-24T21:04:44.017631+00:00] NEW_RECORD: 5042666
[2026-11-24T21:04:49.760897+00:00] NEW_RECORD: 5042667
[2026-11-24T21:04:55.389807+00:00] NEW_RECORD: 5042665
[2026-11-24T21:05:00.905018+00:00] NEW_RECORD: 5042664
[2026-11-24T21:05:06.237108+00:00] NEW_RECORD: 5042663
[2026-11-24T21:05:11.968012+00:00] NEW_RECORD: 5042661
[2026-11-24T21:05:17.358535+00:00] NEW_RECORD: 5042662
[2026-11-24T21:05:23.051742+00:00] NEW_RECORD: 5042656
[2026-11-24T21:05:28.394134+00:00] NEW_RECORD: 5042657
[2026-11-24T21:05:33.882502+00:00] NEW_RECORD: 5042658
[2026-11-24T21:05:39.569131+00:00] NEW_RECORD: 5042659
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
[2026-11-24T21:04:38.524330+00:00] NEW_RECORD: 5042713
[2026-11-24T21:04:44.017631+00:00] NEW_RECORD: 5042666
[2026-11-24T21:04:49.760897+00:00] NEW_RECORD: 5042667
[2026-11-24T21:04:55.389807+00:00] NEW_RECORD: 5042665
[2026-11-24T21:05:00.905018+00:00] NEW_RECORD: 5042664
[2026-11-24T21:05:06.237108+00:00] NEW_RECORD: 5042663
[2026-11-24T21:05:11.968012+00:00] NEW_RECORD: 5042661
[2026-11-24T21:05:17.358535+00:00] NEW_RECORD: 5042662
[2026-11-24T21:05:23.051742+00:00] NEW_RECORD: 5042656
[2026-11-24T21:05:28.394134+00:00] NEW_RECORD: 5042657
[2026-11-24T21:05:33.882502+00:00] NEW_RECORD: 5042658
[2026-11-24T21:05:39.569131+00:00] NEW_RECORD: 5042659
[2026-11-24T21:05:45.071886+00:00] NEW_RECORD: 5042660
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
[2026-11-24T21:04:38.524330+00:00] NEW_RECORD: 5042713
[2026-11-24T21:04:44.017631+00:00] NEW_RECORD: 5042666
[2026-11-24T21:04:49.760897+00:00] NEW_RECORD: 5042667
[2026-11-24T21:04:55.389807+00:00] NEW_RECORD: 5042665
[2026-11-24T21:05:00.905018+00:00] NEW_RECORD: 5042664
[2026-11-24T21:05:06.237108+00:00] NEW_RECORD: 5042663
[2026-11-24T21:05:11.968012+00:00] NEW_RECORD: 5042661
[2026-11-24T21:05:17.358535+00:00] NEW_RECORD: 5042662
[2026-11-24T21:05:23.051742+00:00] NEW_RECORD: 5042656
[2026-11-24T21:05:28.394134+00:00] NEW_RECORD: 5042657
[2026-11-24T21:05:33.882502+00:00] NEW_RECORD: 5042658
[2026-11-24T21:05:39.569131+00:00] NEW_RECORD: 5042659
[2026-11-24T21:05:45.071886+00:00] NEW_RECORD: 5042660
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
[2026-11-24T21:04:38.524330+00:00] NEW_RECORD: 5042713
[2026-11-24T21:04:44.017631+00:00] NEW_RECORD: 5042666
[2026-11-24T21:04:49.760897+00:00] NEW_RECORD: 5042667
[2026-11-24T21:04:55.389807+00:00] NEW_RECORD: 5042665
[2026-11-24T21:05:00.905018+00:00] NEW_RECORD: 5042664
[2026-11-24T21:05:06.237108+00:00] NEW_RECORD: 5042663
[2026-11-24T21:05:11.968012+00:00] NEW_RECORD: 5042661
[2026-11-24T21:05:17.358535+00:00] NEW_RECORD: 5042662
[2026-11-24T21:05:23.051742+00:00] NEW_RECORD: 5042656
[2026-11-24T21:05:28.394134+00:00] NEW_RECORD: 5042657
[2026-11-24T21:05:33.882502+00:00] NEW_RECORD: 5042658
[2026-11-24T21:05:39.569131+00:00] NEW_RECORD: 5042659
[2026-11-24T21:05:45.071886+00:00] NEW_RECORD: 5042660
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
[2026-11-24T21:04:38.524330+00:00] NEW_RECORD: 5042713
[2026-11-24T21:04:44.017631+00:00] NEW_RECORD: 5042666
[2026-11-24T21:04:49.760897+00:00] NEW_RECORD: 5042667
[2026-11-24T21:04:55.389807+00:00] NEW_RECORD: 5042665
[2026-11-24T21:05:00.905018+00:00] NEW_RECORD: 5042664
[2026-11-24T21:05:06.237108+00:00] NEW_RECORD: 5042663
[2026-11-24T21:05:11.968012+00:00] NEW_RECORD: 5042661
[2026-11-24T21:05:17.358535+00:00] NEW_RECORD: 5042662
[2026-11-24T21:05:23.051742+00:00] NEW_RECORD: 5042656
[2026-11-24T21:05:28.394134+00:00] NEW_RECORD: 5042657
[2026-11-24T21:05:33.882502+00:00] NEW_RECORD: 5042658
[2026-11-24T21:05:39.569131+00:00] NEW_RECORD: 5042659
[2026-11-24T21:05:45.071886+00:00] NEW_RECORD: 5042660
[2026-11-24T21:05:54.193072+00:00] NEW_RECORD: 5042629
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
[2026-11-24T21:04:38.524330+00:00] NEW_RECORD: 5042713
[2026-11-24T21:04:44.017631+00:00] NEW_RECORD: 5042666
[2026-11-24T21:04:49.760897+00:00] NEW_RECORD: 5042667
[2026-11-24T21:04:55.389807+00:00] NEW_RECORD: 5042665
[2026-11-24T21:05:00.905018+00:00] NEW_RECORD: 5042664
[2026-11-24T21:05:06.237108+00:00] NEW_RECORD: 5042663
[2026-11-24T21:05:11.968012+00:00] NEW_RECORD: 5042661
[2026-11-24T21:05:17.358535+00:00] NEW_RECORD: 5042662
[2026-11-24T21:05:23.051742+00:00] NEW_RECORD: 5042656
[2026-11-24T21:05:28.394134+00:00] NEW_RECORD: 5042657
[2026-11-24T21:05:33.882502+00:00] NEW_RECORD: 5042658
[2026-11-24T21:05:39.569131+00:00] NEW_RECORD: 5042659
[2026-11-24T21:05:45.071886+00:00] NEW_RECORD: 5042660
[2026-11-24T21:05:54.193072+00:00] NEW_RECORD: 5042629
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
[2026-11-24T21:04:38.524330+00:00] NEW_RECORD: 5042713
[2026-11-24T21:04:44.017631+00:00] NEW_RECORD: 5042666
[2026-11-24T21:04:49.760897+00:00] NEW_RECORD: 5042667
[2026-11-24T21:04:55.389807+00:00] NEW_RECORD: 5042665
[2026-11-24T21:05:00.905018+00:00] NEW_RECORD: 5042664
[2026-11-24T21:05:06.237108+00:00] NEW_RECORD: 5042663
[2026-11-24T21:05:11.968012+00:00] NEW_RECORD: 5042661
[2026-11-24T21:05:17.358535+00:00] NEW_RECORD: 5042662
[2026-11-24T21:05:23.051742+00:00] NEW_RECORD: 5042656
[2026-11-24T21:05:28.394134+00:00] NEW_RECORD: 5042657
[2026-11-24T21:05:33.882502+00:00] NEW_RECORD: 5042658
[2026-11-24T21:05:39.569131+00:00] NEW_RECORD: 5042659
[2026-11-24T21:05:45.071886+00:00] NEW_RECORD: 5042660
[2026-11-24T21:05:54.193072+00:00] NEW_RECORD: 5042629
[2026-11-24T21:06:01.249958+00:00] NEW_RECORD: 5042628
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
[2026-11-24T21:04:38.524330+00:00] NEW_RECORD: 5042713
[2026-11-24T21:04:44.017631+00:00] NEW_RECORD: 5042666
[2026-11-24T21:04:49.760897+00:00] NEW_RECORD: 5042667
[2026-11-24T21:04:55.389807+00:00] NEW_RECORD: 5042665
[2026-11-24T21:05:00.905018+00:00] NEW_RECORD: 5042664
[2026-11-24T21:05:06.237108+00:00] NEW_RECORD: 5042663
[2026-11-24T21:05:11.968012+00:00] NEW_RECORD: 5042661
[2026-11-24T21:05:17.358535+00:00] NEW_RECORD: 5042662
[2026-11-24T21:05:23.051742+00:00] NEW_RECORD: 5042656
[2026-11-24T21:05:28.394134+00:00] NEW_RECORD: 5042657
[2026-11-24T21:05:33.882502+00:00] NEW_RECORD: 5042658
[2026-11-24T21:05:39.569131+00:00] NEW_RECORD: 5042659
[2026-11-24T21:05:45.071886+00:00] NEW_RECORD: 5042660
[2026-11-24T21:05:54.193072+00:00] NEW_RECORD: 5042629
[2026-11-24T21:06:01.249958+00:00] NEW_RECORD: 5042628
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
[2026-11-24T21:04:38.524330+00:00] NEW_RECORD: 5042713
[2026-11-24T21:04:44.017631+00:00] NEW_RECORD: 5042666
[2026-11-24T21:04:49.760897+00:00] NEW_RECORD: 5042667
[2026-11-24T21:04:55.389807+00:00] NEW_RECORD: 5042665
[2026-11-24T21:05:00.905018+00:00] NEW_RECORD: 5042664
[2026-11-24T21:05:06.237108+00:00] NEW_RECORD: 5042663
[2026-11-24T21:05:11.968012+00:00] NEW_RECORD: 5042661
[2026-11-24T21:05:17.358535+00:00] NEW_RECORD: 5042662
[2026-11-24T21:05:23.051742+00:00] NEW_RECORD: 5042656
[2026-11-24T21:05:28.394134+00:00] NEW_RECORD: 5042657
[2026-11-24T21:05:33.882502+00:00] NEW_RECORD: 5042658
[2026-11-24T21:05:39.569131+00:00] NEW_RECORD: 5042659
[2026-11-24T21:05:45.071886+00:00] NEW_RECORD: 5042660
[2026-11-24T21:05:54.193072+00:00] NEW_RECORD: 5042629
[2026-11-24T21:06:01.249958+00:00] NEW_RECORD: 5042628
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
[2026-11-24T21:04:38.524330+00:00] NEW_RECORD: 5042713
[2026-11-24T21:04:44.017631+00:00] NEW_RECORD: 5042666
[2026-11-24T21:04:49.760897+00:00] NEW_RECORD: 5042667
[2026-11-24T21:04:55.389807+00:00] NEW_RECORD: 5042665
[2026-11-24T21:05:00.905018+00:00] NEW_RECORD: 5042664
[2026-11-24T21:05:06.237108+00:00] NEW_RECORD: 5042663
[2026-11-24T21:05:11.968012+00:00] NEW_RECORD: 5042661
[2026-11-24T21:05:17.358535+00:00] NEW_RECORD: 5042662
[2026-11-24T21:05:23.051742+00:00] NEW_RECORD: 5042656
[2026-11-24T21:05:28.394134+00:00] NEW_RECORD: 5042657
[2026-11-24T21:05:33.882502+00:00] NEW_RECORD: 5042658
[2026-11-24T21:05:39.569131+00:00] NEW_RECORD: 5042659
[2026-11-24T21:05:45.071886+00:00] NEW_RECORD: 5042660
[2026-11-24T21:05:54.193072+00:00] NEW_RECORD: 5042629
[2026-11-24T21:06:01.249958+00:00] NEW_RECORD: 5042628
[2026-11-24T21:06:07.470956+00:00] NEW_RECORD: 5042626
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
[2026-11-24T21:04:38.524330+00:00] NEW_RECORD: 5042713
[2026-11-24T21:04:44.017631+00:00] NEW_RECORD: 5042666
[2026-11-24T21:04:49.760897+00:00] NEW_RECORD: 5042667
[2026-11-24T21:04:55.389807+00:00] NEW_RECORD: 5042665
[2026-11-24T21:05:00.905018+00:00] NEW_RECORD: 5042664
[2026-11-24T21:05:06.237108+00:00] NEW_RECORD: 5042663
[2026-11-24T21:05:11.968012+00:00] NEW_RECORD: 5042661
[2026-11-24T21:05:17.358535+00:00] NEW_RECORD: 5042662
[2026-11-24T21:05:23.051742+00:00] NEW_RECORD: 5042656
[2026-11-24T21:05:28.394134+00:00] NEW_RECORD: 5042657
[2026-11-24T21:05:33.882502+00:00] NEW_RECORD: 5042658
[2026-11-24T21:05:39.569131+00:00] NEW_RECORD: 5042659
[2026-11-24T21:05:45.071886+00:00] NEW_RECORD: 5042660
[2026-11-24T21:05:54.193072+00:00] NEW_RECORD: 5042629
[2026-11-24T21:06:01.249958+00:00] NEW_RECORD: 5042628
[2026-11-24T21:06:07.470956+00:00] NEW_RECORD: 5042626
Database ready: depi_genomics; schema: genetic_variants; 8 tables checked/created.
Loaded/updated 12 population rows.
clinvar_variants                        0
genes                                   0
variant_genes                           0
variant_conditions                      0
alfa_frequencies                        0
populations                            12
gene_genomic_locations                  0
gene_mim                                0
pipeline_queue                          0
pipeline_events                         0
pipeline_state                          0
sensor_readings                         0
sensor_alerts                           0
Starting initial ClinVar search...
Found 566512 ClinVar UIDs and inserted them into SQL queue.
SQL Server ClinVar pipeline started. Press Ctrl+C to stop.
API request failed (attempt 1/4): HTTPSConnectionPool(host='eutils.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
API request failed (attempt 1/4): HTTPSConnectionPool(host='api.ncbi.nlm.nih.gov', port=443): Read timed out. (read timeout=90). Retrying in 5 seconds...
[2026-11-24T21:00:16.836867+00:00] NEW_RECORD: 5043398
[2026-11-24T21:00:18.126900+00:00] NEW_RECORD: 5043396
[2026-11-24T21:02:33.976059+00:00] NEW_RECORD: 5043366
[2026-11-24T21:02:34.627912+00:00] Update search: 0 IDs found.
[2026-11-24T21:02:39.747906+00:00] NEW_RECORD: 5043387
[2026-11-24T21:02:45.365713+00:00] NEW_RECORD: 5043316
[2026-11-24T21:02:58.797561+00:00] NEW_RECORD: 5043257
[2026-11-24T21:03:06.129223+00:00] NEW_RECORD: 5042872
[2026-11-24T21:03:19.573283+00:00] NEW_RECORD: 5043256
[2026-11-24T21:03:24.929304+00:00] NEW_RECORD: 5042799
[2026-11-24T21:03:30.289231+00:00] NEW_RECORD: 5042797
[2026-11-24T21:03:35.292414+00:00] NEW_RECORD: 5042798
[2026-11-24T21:03:41.038562+00:00] NEW_RECORD: 5042796
[2026-11-24T21:03:46.611949+00:00] NEW_RECORD: 5042795
[2026-11-24T21:03:49.264785+00:00] NEW_RECORD: 5042757
[2026-11-24T21:03:54.931892+00:00] NEW_RECORD: 5042794
API request failed (attempt 1/4): 502 Server Error: Bad Gateway for url: https://api.ncbi.nlm.nih.gov/variation/v0/interval/NC_000011.10:108289647:3/overlapping_frequency_records. Retrying in 5 seconds...
[2026-11-24T21:04:38.524330+00:00] NEW_RECORD: 5042713
[2026-11-24T21:04:44.017631+00:00] NEW_RECORD: 5042666
[2026-11-24T21:04:49.760897+00:00] NEW_RECORD: 5042667
[2026-11-24T21:04:55.389807+00:00] NEW_RECORD: 5042665
[2026-11-24T21:05:00.905018+00:00] NEW_RECORD: 5042664
[2026-11-24T21:05:06.237108+00:00] NEW_RECORD: 5042663
[2026-11-24T21:05:11.968012+00:00] NEW_RECORD: 5042661
[2026-11-24T21:05:17.358535+00:00] NEW_RECORD: 5042662
[2026-11-24T21:05:23.051742+00:00] NEW_RECORD: 5042656
[2026-11-24T21:05:28.394134+00:00] NEW_RECORD: 5042657
[2026-11-24T21:05:33.882502+00:00] NEW_RECORD: 5042658
[2026-11-24T21:05:39.569131+00:00] NEW_RECORD: 5042659
[2026-11-24T21:05:45.071886+00:00] NEW_RECORD: 5042660
[2026-11-24T21:05:54.193072+00:00] NEW_RECORD: 5042629
[2026-11-24T21:06:01.249958+00:00] NEW_RECORD: 5042628
[2026-11-24T21:06:07.470956+00:00] NEW_RECORD: 5042626
[2026-11-24T21:06:12.773467+00:00] NEW_RECORD: 5042627
[2026-11-24T21:06:21.973858+00:00] NEW_RECORD: 5042624
[2026-11-24T21:06:28.923108+00:00] NEW_RECORD: 5042625
[2026-11-24T21:06:35.268246+00:00] NEW_RECORD: 5042622
[2026-11-24T21:06:43.360705+00:00] NEW_RECORD: 5042620
[2026-11-24T21:06:48.446477+00:00] NEW_RECORD: 5042610
[2026-11-24T21:06:55.340302+00:00] NEW_RECORD: 5042612
[2026-11-24T21:07:00.917780+00:00] NEW_RECORD: 5042613
[2026-11-24T21:07:06.327550+00:00] NEW_RECORD: 5042494
[2026-11-24T21:07:11.876814+00:00] NEW_RECORD: 5042481
[2026-11-24T21:07:17.489298+00:00] NEW_RECORD: 5042480
[2026-11-24T21:07:24.477728+00:00] NEW_RECORD: 5042479
[2026-11-24T21:07:29.696975+00:00] NEW_RECORD: 5042478
[2026-11-24T21:07:36.081325+00:00] NEW_RECORD: 5042477
[2026-11-24T21:07:37.356613+00:00] Update search: 0 IDs found.
[2026-11-24T21:07:43.761088+00:00] NEW_RECORD: 5042476
[2026-11-24T21:07:49.614427+00:00] NEW_RECORD: 5042475
[2026-11-24T21:07:56.200519+00:00] NEW_RECORD: 5042474
[2026-11-24T21:08:04.242317+00:00] NEW_RECORD: 5042473
[2026-11-24T21:08:10.270984+00:00] NEW_RECORD: 5042472
[2026-11-24T21:08:16.335674+00:00] NEW_RECORD: 5042470
[2026-11-24T21:08:22.650177+00:00] NEW_RECORD: 5042468
[2026-11-24T21:08:29.123642+00:00] NEW_RECORD: 5042469
[2026-11-24T21:08:35.441463+00:00] NEW_RECORD: 5042466
[2026-11-24T21:08:41.753231+00:00] NEW_RECORD: 5042467
[2026-11-24T21:08:47.641513+00:00] NEW_RECORD: 5042465
[2026-11-24T21:08:56.092249+00:00] NEW_RECORD: 5042464
[2026-11-24T21:09:02.850657+00:00] NEW_RECORD: 5042463
[2026-11-24T21:09:09.174535+00:00] NEW_RECORD: 5042461
[2026-11-24T21:09:15.584829+00:00] NEW_RECORD: 5042462
[2026-11-24T21:09:22.308992+00:00] NEW_RECORD: 5042459
