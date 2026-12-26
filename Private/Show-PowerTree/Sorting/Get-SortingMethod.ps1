function Get-SortingMethod {
    [CmdletBinding()]
    param(
        [boolean]$SortBySize,
        [boolean]$SortByName,
        [boolean]$SortByModificationDate,
        [boolean]$SortByCreationDate,
        [boolean]$SortByLastAccessDate,
        [ValidateSet('size', 'name', 'ModificationDate', 'CreationDate', 'LastAccessDate', 'md', 'cd', 'la', '')]
        [string]$Sort,
        [ValidateScript({ $script:ValidSortOptions -contains $PSItem })]
        [string]$DefaultSort
    )

    if ($Sort) {
        switch ($Sort) {
            'size' { $SortBySize = $true }
            'name' { $SortByName = $true }
            'md' { $SortByModificationDate = $true }
            'ModificationDate' { $SortByModificationDate = $true }
            'cd' { $SortByCreationDate = $true }
            'CreationDate' { $SortByCreationDate = $true }
            'la' { $SortByLastAccessDate = $true }
            'LastAccessDate' { $SortByLastAccessDate = $true }
        }
    }

    $sortBy = $DefaultSort # Default sorting from PowerTree.config.json
    if ($SortByModificationDate) { $sortBy = 'Modification Date' }
    elseif ($SortByCreationDate) { $sortBy = 'Creation Date' }
    elseif ($SortByLastAccessDate) { $sortBy = 'Last Access Date' }
    elseif ($SortBySize) { $sortBy = 'Size' }
    elseif ($SortByName) { $sortBy = 'Name' }

    return $sortBy
}

# Function to sort items based on specified criteria
function Group-Items {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [System.Object[]]$Items,

        [Parameter(Mandatory = $true)]
        [string]$SortBy,

        [Parameter()]
        [bool]$SortDescending = $false
    )

    if ($null -eq $Items -or $Items.Count -eq 0) {
        return @()
    }

    $sorted = switch ($SortBy) {
        'Modification Date' {
            $Items | Sort-Object -Property LastWriteTime
        }
        'Creation Date' {
            $Items | Sort-Object -Property CreationTime
        }
        'Last Access Date' {
            $Items | Sort-Object -Property LastAccessTime
        }
        'Name' {
            $Items | Sort-Object -Property Name
        }
        'Size' {
            $Items | Sort-Object -Property { if ($PSItem -is [System.IO.DirectoryInfo]) {
                    # For directories, calculate total size of contents
                    (Get-ChildItem -LiteralPath $PSItem.FullName -Recurse -File -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
                } else {
                    # For files, use file length
                    $PSItem.Length
                }
            }
        }

        default {
            $Items | Sort-Object -Property Name
        }
    }

    if ($SortDescending) {
        # When sorting in descending order, we need to be specific about the property
        switch ($SortBy) {
            'Modification Date' { return $Items | Sort-Object -Property LastWriteTime -Descending }
            'Creation Date' { return $Items | Sort-Object -Property CreationTime -Descending }
            'Last Access Date' { return $Items | Sort-Object -Property LastAccessTime -Descending }
            'Name' { return $Items | Sort-Object -Property Name -Descending }
            'Size' {
                return $Items | Sort-Object -Property {
                    if ($PSItem -is [System.IO.DirectoryInfo]) {
                        (Get-ChildItem -LiteralPath $PSItem.FullName -Recurse -File -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
                    } else {
                        $PSItem.Length
                    }
                } -Descending
            }

            default { return $Items | Sort-Object -Property Name -Descending }
        }
    } else {
        return $sorted
    }
}

# SIG # Begin signature block
# MIIF6QYJKoZIhvcNAQcCoIIF2jCCBdYCAQExDzANBglghkgBZQMEAgEFADB5Bgor
# BgEEAYI3AgEEoGswaTA0BgorBgEEAYI3AgEeMCYCAwEAAAQQH8w7YFlLCE63JNLG
# KX7zUQIBAAIBAAIBAAIBAAIBADAxMA0GCWCGSAFlAwQCAQUABCDXMZUnHJTEJiHD
# pSuNovy0KJdhwaeCuo04WkFS2VP0u6CCA0IwggM+MIICJqADAgECAhB7BpXex9vi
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
# hvcNAQkEMSIEIN70mzkPjCBzzzuh1OjttBwWt44uSsYqtD8uAAxDecS0MA0GCSqG
# SIb3DQEBAQUABIIBAIA6ODishkP8w9emMxm4RfDLbI+yWVp1oN0Lw4ds4pM4saFr
# uM5gzDjQnMOmq/Bt0pawaGI3EAewqm0i+HSx4UuX2ffXmSjoU9PYMV76nZP2bxuO
# BAUoDGIB6aYy64x1xrfNhZfeXn0CqaReSrrmHeqZMaGTDcp3O3IIFqZUhjT9S2Pz
# Ltc+eIpNey4rzX8i+tJTzxn+MSgAc1SXBObIVdVhAHslv6kxYCha4IXKRxOvUGgj
# EU2z91TGUHb0Rey2LDofaQjR3rzfP1Ca9tNDECrwiNiD0CqwUK7k9hMV//e2BoaN
# pkkD+KbNIeGlpovcollpNz3EVpEaXLC8+SCHkwU=
# SIG # End signature block
