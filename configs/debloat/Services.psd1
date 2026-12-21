@{
    Services = @(
        'WSearch',          # Windows Search
        'Spooler',          # Print Spooler
        'Fax',              # Fax
        'WerSvc',           # Windows Error Reporting
        'SysMain',          # SysMain
        'RemoteRegistry',   # Remote Registry
        'TermService',      # Remote Desktop Services
        'TabletInputService', # Touch Keyboard & Handwriting
        'seclogon',         # Secondary Logon
        'SCardSvr',         # Smart Card
        'SCPolicySvc',      # Smart Card Policy
        'MapsBroker',       # Downloaded Maps Manager
        'CscService',       # Offline Files
        'RasMan',           # Remote Access Connection Manager
        'RemoteAccess',     # Routing and Remote Access
        'RetailDemo',       # Retail Demo Service
        'diagnosticshub.standardcollector.service', # Diagnostics Hub
        'DiagTrack',        # Connected User Experiences & Telemetry
        'dmwappushservice', # Device Management Wireless Application Protocol
        'lfsvc' # Geolocation
		'SEMgrSvc' # Payments and NFC/SE Manager
		'TapiSrv' # Telephony
		'WSAIFabricSvc' # AI Service
    )
}
