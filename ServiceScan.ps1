[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$OutputEncoding = [System.Text.Encoding]::UTF8

$servicesPath = "HKLM:\SYSTEM\CurrentControlSet\Services"
$line = '─' * 62
Write-Host ""
Write-Host "  UNLUCKY  /  SERVICE SCANNER" -ForegroundColor Cyan
Write-Host "  Feito por Unlucky" -ForegroundColor Gray
Write-Host "  $line" -ForegroundColor DarkGray
$services = @(Get-ChildItem -Path $servicesPath -ErrorAction Stop)
$checked = 0
$dated = 0
$i = 0
$userName = [System.Security.Principal.WindowsIdentity]::GetCurrent().Name
$timeThreshold = (Get-Date).AddMinutes(-15)

$knownMappings = @{
    "AarSvc" = "AarSvc.dll"; "AppHostSvc" = "apphostsvc.dll"; "AppIDSvc" = "appidsvc.dll"; "AppMgmt" = "appmgmts.dll";
    "AppReadiness" = "AppReadiness.dll"; "AppXSvc" = "appxdeploymentserver.dll"; "AudioEndpointBuilder" = "AudioEndpointBuilder.dll";
    "Audiosrv" = "Audiosrv.dll"; "autotimesvc" = "autotimesvc.dll"; "AxInstSV" = "AxInstSV.dll";
    "BcastDVRUserService" = "BcastDVRUserService.dll"; "BDESVC" = "bdesvc.dll"; "BFE" = "bfe.dll"; "BITS" = "qmgr.dll";
    "BluetoothUserService" = "Microsoft.Bluetooth.UserService.dll"; "BrokerInfrastructure" = "psmsrv.dll";
    "BTAGService" = "BTAGService.dll"; "BthAvctpSvc" = "BthAvctpSvc.dll"; "bthserv" = "bthserv.dll";
    "camsvc" = "CapabilityAccessManager.dll"; "CaptureService" = "CaptureService.dll"; "cbdhsvc" = "cbdhsvc.dll";
    "CDPSvc" = "CDPSvc.dll"; "CDPUserSvc" = "CDPUserSvc.dll"; "CertPropSvc" = "certprop.dll"; "ClipSVC" = "ClipSVC.dll";
    "ConsentUxUserSvc" = "ConsentUxClient.dll"; "CoreMessagingRegistrar" = "coremessaging.dll"; "CscService" = "cscsvc.dll";
    "DcomLaunch" = "rpcss.dll"; "dcsvc" = "dcsvc.dll"; "defragsvc" = "defragsvc.dll";
    "DeviceAssociationBrokerSvc" = "deviceaccess.dll"; "DeviceAssociationService" = "das.dll"; "DeviceInstall" = "umpnpmgr.dll";
    "DevicePickerUserSvc" = "Windows.Devices.Picker.dll"; "DevicesFlowUserSvc" = "DevicesFlowBroker.dll";
    "DevQueryBroker" = "DevQueryBroker.dll"; "diagsvc" = "DiagSvc.dll"; "DiagTrack" = "diagtrack.dll";
    "DispBrokerDesktopSvc" = "DispBroker.Desktop.dll"; "DisplayEnhancementService" = "Microsoft.Graphics.Display.DisplayEnhancementService.dll";
    "DmEnrollmentSvc" = "Windows.Internal.Management.dll"; "dmwappushservice" = "dmwappushsvc.dll"; "Dnscache" = "dnsrslvr.dll";
    "DsmSvc" = "DeviceSetupManager.dll"; "DsSvc" = "DsSvc.dll"; "DusmSvc" = "dusmsvc.dll"; "Eaphost" = "eapsvc.dll";
    "EFS" = "efssvc.dll"; "embeddedmode" = "embeddedmodesvc.dll"; "EntAppSvc" = "EnterpriseAppMgmtSvc.dll";
    "EventLog" = "wevtsvc.dll"; "EventSystem" = "es.dll"; "FontCache" = "FntCache.dll"; "FrameServer" = "FrameServer.dll";
    "gpsvc" = "gpsvc.dll"; "GraphicsPerfSvc" = "GraphicsPerfSvc.dll"; "HomeGroupListener" = "ListSvc.dll";
    "HomeGroupProvider" = "provsvc.dll"; "HvHost" = "hvhostsvc.dll"; "icssvc" = "tetheringservice.dll"; "IKEEXT" = "ikeext.dll";
    "InstallService" = "InstallService.dll"; "iphlpsvc" = "iphlpsvc.dll"; "KeyIso" = "keyiso.dll"; "KtmRm" = "msdtckrm.dll";
    "LanmanServer" = "srvsvc.dll"; "LanmanWorkstation" = "wkssvc.dll"; "lfsvc" = "lfsvc.dll"; "LicenseManager" = "LicenseManagerSvc.dll";
    "lmhosts" = "lmhsvc.dll"; "LSM" = "lsm.dll"; "LxpSvc" = "LanguageOverlayServer.dll"; "MapsBroker" = "moshost.dll";
    "McpManagementService" = "McpManagementService.dll"; "MessagingService" = "MessagingService.dll"; "mpssvc" = "mpssvc.dll";
    "MSiSCSI" = "iscsiexe.dll"; "NaturalAuthentication" = "NaturalAuth.dll"; "NcdAutoSetup" = "NcdAutoSetup.dll";
    "Netlogon" = "netlogon.dll"; "netprofm" = "netprofmsvc.dll"; "NetSetupSvc" = "NetSetupSvc.dll"; "NgcCtnrSvc" = "NgcCtnrSvc.dll";
    "NgcSvc" = "ngcsvc.dll"; "NlaSvc" = "nlasvc.dll"; "OneSyncSvc" = "APHostService.dll"; "p2pimsvc" = "pnrpsvc.dll";
    "PcaSvc" = "pcasvc.dll"; "PhoneSvc" = "PhoneService.dll"; "PimIndexMaintenanceSvc" = "PimIndexMaintenance.dll";
    "PlugPlay" = "umpnpmgr.dll"; "PolicyAgent" = "ipsecsvc.dll"; "Power" = "umpo.dll"; "PrintNotify" = "PrintConfig.dll";
    "PrintWorkflowUserSvc" = "PrintWorkflowService.dll"; "ProfSvc" = "profsvc.dll"; "PushToInstall" = "PushToInstall.dll";
    "RasAuto" = "rasauto.dll"; "RasMan" = "rasmans.dll"; "RemoteAccess" = "mprdim.dll"; "RemoteRegistry" = "regsvc.dll";
    "RetailDemo" = "RDXService.dll"; "RmSvc" = "RMapi.dll"; "RpcEptMapper" = "RpcEpMap.dll"; "RpcSs" = "rpcss.dll";
    "SCardSvr" = "SCardSvr.dll"; "ScDeviceEnum" = "ScDeviceEnum.dll"; "Schedule" = "schedsvc.dll"; "SCPolicySvc" = "certprop.dll";
    "SEMgrSvc" = "SEMgrSvc.dll"; "SensorService" = "SensorService.dll"; "SensrSvc" = "sensrsvc.dll"; "SessionEnv" = "sessenv.dll";
    "SharedAccess" = "ipnathlp.dll"; "SharedRealitySvc" = "SharedRealitySvc.dll"; "ShellHWDetection" = "shsvcs.dll";
    "shpamsvc" = "Windows.SharedPC.AccountManager.dll"; "smphost" = "smphost.dll"; "SmsRouter" = "SmsRouterSvc.dll";
    "SSDPSRV" = "ssdpsrv.dll"; "StateRepository" = "windows.staterepository.dll"; "stisvc" = "wiaservc.dll";
    "StorSvc" = "storsvc.dll"; "swprv" = "swprv.dll"; "SysMain" = "sysmain.dll"; "TabletInputService" = "TabSvc.dll";
    "TapiSrv" = "tapisrv.dll"; "TermService" = "termsrv.dll"; "Themes" = "themeservice.dll"; "TimeBrokerSvc" = "TimeBrokerServer.dll";
    "TokenBroker" = "TokenBroker.dll"; "TroubleshootingSvc" = "MitigationClient.dll"; "tzautoupdate" = "tzautoupdate.dll";
    "UdkUserSvc" = "windowsudk.shellcommon.dll"; "UmRdpService" = "umrdp.dll"; "UnistoreSvc" = "unistore.dll";
    "upnphost" = "upnphost.dll"; "UserDataSvc" = "userdataservice.dll"; "UserManager" = "usermgr.dll"; "UsoSvc" = "usosvc.dll";
    "VacSvc" = "vac.dll"; "VaultSvc" = "vaultsvc.dll"; "vmicguestinterface" = "icsvc.dll"; "vmicheartbeat" = "icsvc.dll";
    "vmickvpexchange" = "icsvc.dll"; "vmicrdv" = "icsvcext.dll"; "vmicshutdown" = "icsvc.dll"; "vmictimesync" = "icsvc.dll";
    "vmicvmsession" = "icsvc.dll"; "vmicvss" = "icsvcext.dll"; "W32Time" = "w32time.dll"; "WaaSMedicSvc" = "WaaSMedicSvc.dll";
    "WalletService" = "WalletService.dll"; "WarpJITSvc" = "Windows.WARP.JITService.dll"; "WbioSrvc" = "wbiosrvc.dll";
    "Wcmsvc" = "wcmsvc.dll"; "WebClient" = "webclnt.dll"; "Wecsvc" = "wecsvc.dll"; "wercplsupport" = "wercplsupport.dll";
    "WerSvc" = "WerSvc.dll"; "WFDSConMgrSvc" = "wfdsconmgrsvc.dll"; "WiaRpc" = "wiarpc.dll"; "WinHttpAutoProxySvc" = "winhttp.dll";
    "Winmgmt" = "WMIsvc.dll"; "WinRM" = "WsmSvc.dll"; "wisvc" = "flightsettings.dll"; "WlanSvc" = "wlansvc.dll";
    "wlidsvc" = "wlidsvc.dll"; "WManSvc" = "Windows.Management.Service.dll"; "workfolderssvc" = "workfolderssvc.dll";
    "WpcMonSvc" = "WpcDesktopMonSvc.dll"; "WPDBusEnum" = "wpdbusenum.dll"; "WpnService" = "WpnService.dll";
    "WpnUserService" = "WpnUserService.dll"; "wscsvc" = "wscsvc.dll"; "wuauserv" = "wuaueng.dll"; "WwanSvc" = "wwansvc.dll";
    "XblAuthManager" = "XblAuthManager.dll"; "XblGameSave" = "XblGameSave.dll"; "XboxGipSvc" = "XboxGipSvc.dll"
}

$contatoreAnomalie = 0
$anomalieLista = [System.Collections.Generic.List[object]]::new()
$modificheRecenti = [System.Collections.Generic.List[string]]::new()

foreach ($service in $services) {
    $serviceName = $service.PSChildName
    $i++
    if (($i % 10) -eq 1) {
        Write-Progress -Activity 'Verificando serviços do Windows' -Status "$i de $($services.Count)  |  $serviceName" -PercentComplete (100 * $i / $services.Count)
    }

    try {
        $regKey = [Microsoft.Win32.RegistryKey]::OpenBaseKey(
            [Microsoft.Win32.RegistryHive]::LocalMachine,
            [Microsoft.Win32.RegistryView]::Registry64
        ).OpenSubKey("SYSTEM\CurrentControlSet\Services\$serviceName")

        if ($regKey) {
            $internalMethod = $regKey.GetType().GetMethod(
                "InternalGetSubKeyTimestamp",
                [System.Reflection.BindingFlags]::NonPublic -bor [System.Reflection.BindingFlags]::Instance
            )
            if ($internalMethod) {
                $lastWrite = [DateTime]::FromFileTime($internalMethod.Invoke($regKey, $null))
            } else {
                $lastWrite = (Get-Item "HKLM:\SYSTEM\CurrentControlSet\Services\$serviceName" -ErrorAction SilentlyContinue).LastWriteTime
            }
            $regKey.Close()

            if ($lastWrite) { $dated++ }
            if ($lastWrite -and $lastWrite -ge $timeThreshold) {
                $modificheRecenti.Add("$serviceName | $($lastWrite.ToString('HH:mm:ss dd/MM/yyyy'))")
            }
        }
    } catch {}

    $parametersPath = "$servicesPath\$serviceName\Parameters"
    if (-not (Test-Path $parametersPath)) { continue }

    $serviceDll = (Get-ItemProperty -Path $parametersPath -Name ServiceDll -ErrorAction SilentlyContinue).ServiceDll
    if (-not $serviceDll) { continue }

    $checked++
    $expandedPath = [System.Environment]::ExpandEnvironmentVariables($serviceDll)
    if (-not (Split-Path $expandedPath -Parent)) {
        $expandedPath = Join-Path "C:\Windows\System32" $expandedPath
    }

    $anomalie = @()
    $fileItem = Get-Item -Path $expandedPath -ErrorAction SilentlyContinue

    if (-not $fileItem) {
        $anomalie += "Arquivo não localizado"
    } else {
        $pathNorm = $expandedPath.ToLower()
        $pathiLegittimi = @(
            "$env:SystemRoot\system32",
            "$env:SystemRoot\syswow64",
            "$env:SystemRoot\system32\spool",
            "$env:SystemRoot\winsxs"
        )
        $pathOk = $pathiLegittimi | Where-Object { $pathNorm.StartsWith($_.ToLower()) }
        if (-not $pathOk) { $anomalie += "Caminho fora da lista esperada" }

        $sig = Get-AuthenticodeSignature -FilePath $expandedPath -ErrorAction SilentlyContinue
        if (-not $sig) {
            $anomalie += "Não foi possível verificar a assinatura"
        } elseif ($sig.Status -eq "NotSigned") {
            $anomalie += "DLL sem assinatura"
        } elseif ($sig.Status -ne "Valid") {
            $anomalie += "Assinatura inválida ou não confirmada — $($sig.Status)"
        } elseif ($sig.SignerCertificate.Subject -notlike "*Microsoft*") {
            $anomalie += "Assinatura de outro fornecedor"
        }

        if ($knownMappings.ContainsKey($serviceName)) {
            if ($fileItem.Name.ToLower() -ne $knownMappings[$serviceName].ToLower()) {
                $anomalie += "Nome da DLL diferente do esperado (referência $($knownMappings[$serviceName]))"
            }
        } else {
            if ($fileItem.Name -notmatch "\.dll$") {
                $anomalie += "Extensão inesperada — $($fileItem.Name)"
            }
        }
    }

    if ($anomalie.Count -gt 0) {
        $contatoreAnomalie++
        $dataModifica = if ($fileItem) { $fileItem.LastWriteTime.ToString("HH:mm:ss dd/MM/yyyy") } else { "Indisponível" }
        $itemBlock = [PSCustomObject]@{
            Servizio = $serviceName
            File     = $expandedPath
            Modifica = $dataModifica
            Stato    = ($anomalie -join " | ")
        }
        $anomalieLista.Add($itemBlock)
    }
}



Write-Progress -Activity 'Verificando serviços do Windows' -Completed
Write-Host "  $env:COMPUTERNAME  /  $userName" -ForegroundColor White
Write-Host "  $(Get-Date -Format 'dd/MM/yyyy  HH:mm:ss')" -ForegroundColor Gray
Write-Host ""
Write-Host "  $($services.Count) chaves   /   $checked com ServiceDll   /   $contatoreAnomalie com alerta" -ForegroundColor White
Write-Host "  $line" -ForegroundColor DarkGray
Write-Host "  01   DLLs DE SERVIÇOS" -ForegroundColor Cyan
if ($checked -eq 0) {
    Write-Host "  Nenhuma entrada ServiceDll pôde ser analisada." -ForegroundColor Yellow
} elseif ($contatoreAnomalie -eq 0) {
    Write-Host "  Nenhum alerta nas entradas analisadas." -ForegroundColor Green
} else {
    foreach ($item in ($anomalieLista | Sort-Object Servizio)) {
        Write-Host ""
        Write-Host "  [!] $($item.Servizio)" -ForegroundColor Yellow
        Write-Host "      $($item.Stato)" -ForegroundColor White
        Write-Host "      Arquivo     $($item.File)" -ForegroundColor Gray
        Write-Host "      Alterado em $($item.Modifica)" -ForegroundColor Gray
    }
    Write-Host ""
    Write-Host "  Os alertas indicam itens para revisão." -ForegroundColor Gray
}
Write-Host "  $line" -ForegroundColor DarkGray
Write-Host "  02   REGISTRO  /  ÚLTIMOS 15 MINUTOS" -ForegroundColor Cyan
if ($dated -eq 0) {
    Write-Host "  Datas das chaves indisponíveis nesta execução." -ForegroundColor Yellow
} else {
    Write-Host "  $($modificheRecenti.Count) alterações recentes em $dated chaves com data disponível." -ForegroundColor White
    foreach ($m in $modificheRecenti) { Write-Host "      $m" -ForegroundColor Gray }
}
Write-Host "  $line" -ForegroundColor DarkGray
if ([Environment]::UserInteractive -and -not [Console]::IsInputRedirected) {
    $null = Read-Host '  Pressione Enter para sair'
}
