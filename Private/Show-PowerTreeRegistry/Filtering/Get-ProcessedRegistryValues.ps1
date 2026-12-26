
function Get-ProcessedRegistryValues {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [Microsoft.Win32.RegistryKey]$RegKey,
        [Parameter(Mandatory = $false)]
        [hashtable]$RegistryTypeMap,
        [Parameter(Mandatory = $false)]
        [bool]$UseRegistryDataTypes,
        [Parameter(Mandatory = $false)]
        [string[]]$Include,
        [Parameter(Mandatory = $false)]
        [string[]]$Exclude,
        [Parameter(Mandatory = $false)]
        [bool]$HasValueFilters
    )

    $valueItems = @()

    foreach ($valueName in $RegKey.GetValueNames()) {
        $valueType = $RegKey.GetValueKind($valueName)
        $displayName = if ($valueName -eq '') { '(Default)' } else { $valueName }
        $value = $RegKey.GetValue($valueName)

        # Apply include/exclude filters only if needed
        if ($HasValueFilters) {
            $shouldInclude = ($Include.Count -eq 0) -or (Test-FilterMatch -ItemName $displayName -Patterns $Include)
            $shouldExclude = Test-FilterMatch -ItemName $displayName -Patterns $Exclude

            if (-not $shouldInclude -or $shouldExclude) {
                continue
            }
        }

        # Choose between PowerShell type or Registry type
        $displayType = if ($UseRegistryDataTypes) {
            $RegistryTypeMap[$valueType.ToString()]
        } else {
            $valueType.ToString()
        }

        $valueItems += [PSCustomObject]@{
            TypeName = $displayType
            Name     = $displayName
            Value    = $value
            IsLast   = $false
        }
    }

    return $valueItems
}

# SIG # Begin signature block
# MIIF6QYJKoZIhvcNAQcCoIIF2jCCBdYCAQExDzANBglghkgBZQMEAgEFADB5Bgor
# BgEEAYI3AgEEoGswaTA0BgorBgEEAYI3AgEeMCYCAwEAAAQQH8w7YFlLCE63JNLG
# KX7zUQIBAAIBAAIBAAIBAAIBADAxMA0GCWCGSAFlAwQCAQUABCBAzOLsOXTUCBWp
# l8etXFh68ek2hfjv7WGU/3cVQlPgc6CCA0IwggM+MIICJqADAgECAhB7BpXex9vi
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
# hvcNAQkEMSIEIIGjrZhrmSYpqxnGGqXImIAxnDDswYUrtQj+UIEP6e+OMA0GCSqG
# SIb3DQEBAQUABIIBAKRqR+AIUJ9b40tZyxJeg40dED6s4nzNG5A4NwW1cD/BW1T3
# uXwHmSMcRZbGrZF/RMt1g1IzmxGU6SmKyVYJUuqGIUXeAeDNf91Uj4siq4/qlTIB
# Ags92h+fc45NIBtWUPh13tXh3Dvca2MYb3kZSv6rD8odQ1DA/it3pClBadYhHzkL
# 5XZ8m1rzmuhqnlvv3j8QnBf/qbuzekjLYDaC8mstV6SDjTgpHCWubqPsO6dj+cV2
# oD2lbszeTq6owk4nizQ6MRar0YJY0NULPZBLdGeMNRlFiJ+CKWiHiwglz5iQPB4I
# eSVHSToQah10CgSE+w4JZ+ILfw/o7ptEGJwIWxw=
# SIG # End signature block
