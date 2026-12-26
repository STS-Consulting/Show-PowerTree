
function Invoke-RegistryItemSorting {
    [CmdletBinding()]
    param (
        [array]$ValueItems,
        [array]$KeyItems,
        [bool]$SortValuesByType,
        [bool]$SortDescending
    )

    $allItems = @()

    # Handle value sorting
    if ($ValueItems.Count -gt 0) {
        if (-not $SortValuesByType) {
            # Registry Editor style: (Default) first, then alphabetical
            $defaultValue = $ValueItems | Where-Object { $PSItem.Name -eq '(Default)' }
            $otherValues = $ValueItems | Where-Object { $PSItem.Name -ne '(Default)' }

            # Sort other values by name with descending option
            if ($SortDescending) {
                $otherValues = $otherValues | Sort-Object Name -Descending
            } else {
                $otherValues = $otherValues | Sort-Object Name
            }

            # Add default first (if exists), then other values
            if ($defaultValue) {
                $allItems += $defaultValue
            }
            $allItems += $otherValues
        } else {
            # When sorting by type, add all values for later sorting
            $allItems += $ValueItems
        }
    }

    # Handle key sorting
    if ($KeyItems.Count -gt 0) {
        if (-not $SortValuesByType) {
            # Sort child keys by name with descending option
            if ($SortDescending) {
                $KeyItems = $KeyItems | Sort-Object Name -Descending
            } else {
                $KeyItems = $KeyItems | Sort-Object Name
            }
        }
        $allItems += $KeyItems
    }

    # Sort by TypeName if requested (this overrides the natural registry order)
    if ($SortValuesByType -and $allItems.Count -gt 0) {
        if ($SortDescending) {
            $allItems = $allItems | Sort-Object TypeName -Descending
        } else {
            $allItems = $allItems | Sort-Object TypeName
        }
    }

    return $allItems
}

# SIG # Begin signature block
# MIIF6QYJKoZIhvcNAQcCoIIF2jCCBdYCAQExDzANBglghkgBZQMEAgEFADB5Bgor
# BgEEAYI3AgEEoGswaTA0BgorBgEEAYI3AgEeMCYCAwEAAAQQH8w7YFlLCE63JNLG
# KX7zUQIBAAIBAAIBAAIBAAIBADAxMA0GCWCGSAFlAwQCAQUABCAY1ge7USFz3wOR
# 9yoF3U3k2kgNj4pyYPju8z+Dkhb8G6CCA0IwggM+MIICJqADAgECAhB7BpXex9vi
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
# hvcNAQkEMSIEIBI28flhLeQfyvUO1+b9MdaCupfjXh5USDnw0K1HehCJMA0GCSqG
# SIb3DQEBAQUABIIBALkvc2nDyUgl1GSBYMEJHeCpa2eqi8Rl5EHJyjyblc03O0FP
# 8i2xOZHjKMOWTQbmo+jGYFuWg+IxA9OoC7evgbQwuBzSjo9vIWZm9wiu0aZiVV8y
# XoQuc5xiF/V1HwWS2Q2kRcQuge3DiGACxv6pWsqLY1u/DWkrpwFnisqxr3JSzfUT
# FwDDz1kgdESB4TuM2fYAT1GHq9dzn2DXTwjQ6oFLJrClBZEi7aCOSisCXXUwuHwz
# aGuGDFRSHsjs+cKOhMdV1xk84Mga3KN/u2tkmBs/Lq1VdBXN3uvNFrGxazV081vR
# um1065hnbS6FJVBqQbREOS90uEMaqdF3ll9y5L4=
# SIG # End signature block
