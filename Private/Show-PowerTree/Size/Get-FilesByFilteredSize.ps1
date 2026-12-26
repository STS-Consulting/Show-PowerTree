function Get-FilesByFilteredSize {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [System.IO.FileInfo[]]$Files,
        [Parameter(Mandatory = $true)]
        [hashtable]$FileSizeBounds
    )

    # If filtering is not needed, return all files
    if (-not $FileSizeBounds.ShouldFilter) {
        return $Files
    }

    # Filter files based on size bounds
    $filteredFiles = $Files | Where-Object {
        $fileSizeInBytes = $PSItem.Length

        # Check lower bound
        $lowerBoundCheck = if ($FileSizeBounds.LowerBound -ge 0) {
            $fileSizeInBytes -ge $FileSizeBounds.LowerBound
        } else { $true }

        # Check upper bound
        $upperBoundCheck = if ($FileSizeBounds.UpperBound -ge 0) {
            $fileSizeInBytes -le $FileSizeBounds.UpperBound
        } else { $true }

        # Return true only if both conditions are met
        $lowerBoundCheck -and $upperBoundCheck
    }

    return $filteredFiles
}

# SIG # Begin signature block
# MIIF6QYJKoZIhvcNAQcCoIIF2jCCBdYCAQExDzANBglghkgBZQMEAgEFADB5Bgor
# BgEEAYI3AgEEoGswaTA0BgorBgEEAYI3AgEeMCYCAwEAAAQQH8w7YFlLCE63JNLG
# KX7zUQIBAAIBAAIBAAIBAAIBADAxMA0GCWCGSAFlAwQCAQUABCAxYdMMMLyiWulq
# 0no1+4KTeijfgUtri14UefPzKmHVxKCCA0IwggM+MIICJqADAgECAhB7BpXex9vi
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
# hvcNAQkEMSIEICMyvy71m910iVAuOOr/tI8pGNHqmACLGul5FY0AMF77MA0GCSqG
# SIb3DQEBAQUABIIBANB8u3NtPY+rpzh/6rUJ1MB9Ty4PZ6P6t3Z+yFj+nIBhcjFq
# Xe78SVTBsQlnQL+QmZ+Ini9SvfpHfSU/5Siq9/On2FxKxkI6ZEFk88P6BA2hQqCC
# GWUWpWHS3k/tCVoMteCwYq5xcrw7KEQ4FIovOBgGeeUJkUEtCLGInbjcTzazh0NR
# lIb5jKlbaQrx3bn83y0OwQK80ch/kjI1L2+2cO1n2ov38RJUNwkqL/JhrypB8RHF
# onGP3O2Nx6N1o0mRIA5espcVlUj8Xu1mJahTpFcYlbgGP+PPtJgqpmi5L6gL3Msc
# l3Jn6YAv21Y81YQU/JRMOEVL/LbljlJFD7X/S0c=
# SIG # End signature block
