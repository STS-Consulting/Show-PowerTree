function Get-Path {
    [CmdletBinding()]
    param (
        [string]$Path
    )

    # Remove Computer\ prefix if present
    $Path = $Path -replace '^Computer\\', ''

    # Convert full hive names to short forms
    $Path = $Path -replace '^HKEY_LOCAL_MACHINE\\?', 'HKLM:\'
    $Path = $Path -replace '^HKEY_CURRENT_USER\\?', 'HKCU:\'
    $Path = $Path -replace '^HKEY_CLASSES_ROOT\\?', 'HKCR:\'
    $Path = $Path -replace '^HKEY_USERS\\?', 'HKU:\'
    $Path = $Path -replace '^HKEY_CURRENT_CONFIG\\?', 'HKCC:\'

    # Ensure path ends with :\ if it's just the hive
    if ($Path -match '^HK[A-Z]+$') {
        $Path += ':\'
    }

    if (-not (Test-Path $Path)) {
        Write-Error "$Path - Path does not exist"
        exit 1
    }
    if ((Get-Item $Path).GetType().Name -ne 'RegistryKey') {
        Write-Error "$Path - Path is not a registry key"
        exit 1
    }

    return $Path
}

# SIG # Begin signature block
# MIIF6QYJKoZIhvcNAQcCoIIF2jCCBdYCAQExDzANBglghkgBZQMEAgEFADB5Bgor
# BgEEAYI3AgEEoGswaTA0BgorBgEEAYI3AgEeMCYCAwEAAAQQH8w7YFlLCE63JNLG
# KX7zUQIBAAIBAAIBAAIBAAIBADAxMA0GCWCGSAFlAwQCAQUABCCnM+VdHSvLCWke
# 8O3CETXAQT8Da/ULrs/FaQqj2TTTeqCCA0IwggM+MIICJqADAgECAhB7BpXex9vi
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
# hvcNAQkEMSIEIAPGOcH2ruINvKg2TZmjxl3gdITdibncIHKZEWkvnnpZMA0GCSqG
# SIb3DQEBAQUABIIBANB98ha2vA15ly9LDX9iiIjEA7RYaEFWn6w3smHlG7QRJYb8
# 9K/TdwiqZc/afurv8r6zclu5cSg0ePSON0U/MFpZvuc73LtpV+PzZx67tgvB8dcs
# d668JM2H881OGzIV6ZIJSaolklqMDtw9+JjNTZlF4GnOf8RKanM+y2J8qJcPu9zq
# qgpJ6BHURKlcJY64mHifd0goQHXFxaunvfkeDZZImpzf28an4gWEcJSWrhC7+OlE
# a5I/g040cbymKdntuQL+tmvJF2cBaeCREf9D136HRiFFvWIlE0n498RB5trtQ89v
# Nc9Vm/TLJ/I/JjcDFfZLXAeRgoUJ19Y+Sth8b+8=
# SIG # End signature block
