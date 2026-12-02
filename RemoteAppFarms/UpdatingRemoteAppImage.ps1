### 1. Find Active broker if you have HA
#Quick Replace
#Finance - Collection name
#start_banking - Alias
#Broker1.cho.corp.google.com - Broker

Import-Module RemoteDesktop

$Broker = (Get-RDConnectionBrokerHighAvailability -ConnectionBroker "Broker1.cho.corp.google.com").ActiveManagementServer

$Broker


### 2. Find alias name etc for the RemoteApp youre updating or making Finance for example

Get-RDRemoteApp -ConnectionBroker $Broker -CollectionName "Finance" |
    Select-Object Alias, DisplayName, IconPath, IconIndex


#### 3. Update the Icon 
Import-Module RemoteDesktop
Set-RDRemoteApp `
    -ConnectionBroker 'chorcb01.cho.corp.ryanair.com' `
    -CollectionName 'Finance' ` #Collection is Finanace or whatever
    -Alias 'start_banking' ` #alias of the RemoteApp
    -IconPath 'C:\Program Files (x86)\EUROCONTROL\NM Applications\start_banking-rds.ico' `
    -IconIndex 0

### 4. Confirm update of Image working 

Get-RDRemoteApp -ConnectionBroker $Broker -CollectionName "Finance" -Alias "start_banking" |
    Select-Object Alias, DisplayName, IconPath, IconIndex

<#Expected result
Alias      DisplayName         IconPath                                                              IconIndex
-----      -----------         --------                                                              ---------
start_chmi CHMI Primary 30.0.0 C:\Program Files (x86)\BANKING\ARPPRODUCTICON.exe                       0
#>

<##Anything else?
Ensure the icon source exists at the same local path on all Session Hosts in the collection. List them with:
powershell #>

Get-RDSessionHost -ConnectionBroker $Broker -CollectionName "Finance" |
    Select-Object SessionHost
    
