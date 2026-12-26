
@{
    # Core module information
    RootModule           = 'Show-PowerTree.psm1'
    ModuleVersion        = '2026.12.24.2000'
    GUID                 = 'bd5a541e-746e-438d-9b57-28f6d9df01a3'
    Author               = 'Bart Spaans'
    CompanyName          = 'Personal'
    Copyright            = '(c) 2025 Bart Spaans. All rights reserved.'
    Description          = 'Advanced directory tree visualization tool with powerful filtering and display options. More information: https://github.com/spaansba/PowerTree'

    # Requirements
    PowerShellVersion    = '7.5'
    CompatiblePSEditions = @('Desktop', 'Core')

    # Exports
    FunctionsToExport    = @('Show-PowerTree', 'Edit-PowerTreeConfiguration', 'Show-PowerTreeRegistry')
    CmdletsToExport      = @()
    VariablesToExport    = @()
    AliasesToExport      = @('ptree', 'Start-PowerTree', 'PowerTree', 'Edit-PtreeConfig', 'Edit-Ptree', 'Edit-PowerTree', 'ptreer', 'PowerRegistry')

    # PowerShell Gallery metadata
    PrivateData          = @{
        PSData = @{
            Tags         = @('FileSystem', 'Directory', 'Tree', 'Cross-Platform', 'PowerTree', 'File-Management', 'System-Administration')
            LicenseUri   = 'https://github.com/spaansba/PowerTree/blob/main/LICENSE'
            ProjectUri   = 'https://github.com/spaansba/PowerTree'
            ReleaseNotes = 'Advanced directory tree visualization with filtering, sorting, and size analysis capabilities.'
        }
    }
}

# SIG # Begin signature block
# MIIF6QYJKoZIhvcNAQcCoIIF2jCCBdYCAQExDzANBglghkgBZQMEAgEFADB5Bgor
# BgEEAYI3AgEEoGswaTA0BgorBgEEAYI3AgEeMCYCAwEAAAQQH8w7YFlLCE63JNLG
# KX7zUQIBAAIBAAIBAAIBAAIBADAxMA0GCWCGSAFlAwQCAQUABCDcVFoUbw4EA3vh
# 6pFKVqN7UKPabArxvK01HhY3ZRSURqCCA0IwggM+MIICJqADAgECAhB7BpXex9vi
# vk+gom1vcxcRMA0GCSqGSIb3DQEBCwUAMDcxNTAzBgNVBAMMLEF1dGhlbnRpY29k
# ZSBDb2RlU2lnbmluZ0NlcnQgMjAyNi4xMi4wNy4yMDEzMB4XDTI2MTIwODA0MDMw
# MloXDTI3MTIwODA0MjMwMlowNzE1MDMGA1UEAwwsQXV0aGVudGljb2RlIENvZGVT
# aWduaW5nQ2VydCAyMDI2LjEyLjA3LjIwMTMwggEiMA0GCSqGSIb3DQEBAQUAA4IB
# DwAwggEKAoIBAQDsP6povw7nwsiLc8utCgoKD7xxfkqQohNQ9cDzmwvlNSCt/HbA
# QHX0Rs8TOi4NGC32Mv8KuIvympKqz1Isf9VO8I6a9c607DaxGPMrWwqKFNwNPyi8
# uxuPZzkVXxmbiBRZU6nmsSEaDJYPWKFVqBRdlkhbu+a4lkyw+dC/QDtTn+LvPPFX
# dqaip7Oj6bmyt8nrs6wBpjXLGhaMZgvo2guUAg0NBUiXX/Qn2heUEVrcjITNOXY7
# 8pEFRMhh1YCTicblaIaRGucGvR8teKqAi+1+4FctlKbWEBEg9oE1DIaS+Z15ZZuc
# EIzfCyfhOEtSU2GM3NhrJx9kbPhshptwhIv1AgMBAAGjRjBEMA4GA1UdDwEB/wQE
# AwIHgDATBgNVHSUEDDAKBggrBgEFBQcDAzAdBgNVHQ4EFgQUKqAfnNBAWoT6zCKq
# qNDCkhhe6EIwDQYJKoZIhvcNAQELBQADggEBACflBJx9urYyGhLiizBO5dgqSXwv
# SEZoybuOmNJaE15CK58pAiDljN2304NcSWEudPMNvLBmysu95d3gUYHDcmNUVMEk
# OiCUpSYGOTKJ22XOvig1MZo8QA2nHqNdlIY1A3bByb9zYU0B3BlP/VL1jUagy092
# gQ1ZERtmhnbFIxl0ux/JnKzu8H+8pT+zgw0cBtdRLq8mDDzwBL1xIT1Se1eAziCI
# qVnohPXnwPEzFeWiuuCSUnqa2ALMmYuHGwthY6arIKf438KneOU4PrU17VZBmEX8
# aW8hs8b7RGPgeLKyqBlxFRYWO7bAJECUgLZXNugdH/rdIdozx5UAt7tSNiIxggH9
# MIIB+QIBATBLMDcxNTAzBgNVBAMMLEF1dGhlbnRpY29kZSBDb2RlU2lnbmluZ0Nl
# cnQgMjAyNi4xMi4wNy4yMDEzAhB7BpXex9vivk+gom1vcxcRMA0GCWCGSAFlAwQC
# AQUAoIGEMBgGCisGAQQBgjcCAQwxCjAIoAKAAKECgAAwGQYJKoZIhvcNAQkDMQwG
# CisGAQQBgjcCAQQwHAYKKwYBBAGCNwIBCzEOMAwGCisGAQQBgjcCARUwLwYJKoZI
# hvcNAQkEMSIEICo/eOBPadTuW2eICrOjrNaVXZv8il273FHrntHkA9CqMA0GCSqG
# SIb3DQEBAQUABIIBAEeg3KrVWNFL6XOwa0AUfargRWk+c41kDcN89s59PQseiBZ0
# NZJw+96ewZ73kzPwmgaoi4QTxhvFIx5fdeWVOX9qTeCNB0iIXXKgdPP2ikosY7hL
# ocR2wdaQMC9sWWsesh1qQtx1rcgBJ99NRjr6WJq6jm/SvOtHBMz9WbEjEnE8o2qS
# yhf6qE/awIQC6GdxvF2ZZDtmQ/zVCnzJlzfgsn4M1+ztTfYRiO+YPGToyLPWoKIJ
# 5kWEXg6If0xlbSCNWKO6YSRhFYETOHZiX426El7YGqEuzmw/SaJLWXOxkSkHe2s/
# BIsrVIoFT3XwS0O1mgVZmTz3cpUgu7+6lvot/Es=
# SIG # End signature block
