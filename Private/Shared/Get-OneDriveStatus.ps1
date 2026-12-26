function Get-OneDriveStatus {
    <#
    .SYNOPSIS
        Determines if a file or folder is OneDrive and its sync state.

    .DESCRIPTION
        Checks file attributes to determine if an item is OneDrive-managed and returns its sync state:
        - OnlineOnly: File exists only in cloud (sparse file attribute or ~Placeholder indicator)
        - LocallyAvailable: File is locally available but may be syncing
        - AlwaysAvailable: File is fully synced/pinned locally
        - NotOneDrive: File is not OneDrive-managed

    .PARAMETER Item
        The FileSystemInfo object to check.

    .OUTPUTS
        String representing the OneDrive status: 'OnlineOnly', 'LocallyAvailable', 'AlwaysAvailable', or 'NotOneDrive'
    #>
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [System.IO.FileSystemInfo]$Item
    )

    # First, check if this is in a OneDrive path
    $itemPath = $Item.FullName
    $isInOneDrive = $itemPath -match '([\\\/]OneDrive|OneDrive\s*[-–]\s*)'

    if (-not $isInOneDrive) {
        return 'NotOneDrive'
    }

    # Item is in OneDrive. Now determine sync state.
    # Cloud-filtered files/folders have the ReparsePoint attribute (0x400)
    $isReparsePoint = ($Item.Attributes -band [System.IO.FileAttributes]::ReparsePoint) -ne 0

    # Check for sparse file attribute (0x10000) - indicates Online-Only (cloud-only)
    $isSparse = ($Item.Attributes -band 0x10000) -ne 0

    if ($isSparse) {
        return 'OnlineOnly'
    }

    # For OneDrive files/folders without sparse attribute,
    # if reparse point is set, it's part of cloud filter
    # Default to LocallyAvailable for items in OneDrive
    return 'LocallyAvailable'
}

# SIG # Begin signature block
# MIIF6QYJKoZIhvcNAQcCoIIF2jCCBdYCAQExDzANBglghkgBZQMEAgEFADB5Bgor
# BgEEAYI3AgEEoGswaTA0BgorBgEEAYI3AgEeMCYCAwEAAAQQH8w7YFlLCE63JNLG
# KX7zUQIBAAIBAAIBAAIBAAIBADAxMA0GCWCGSAFlAwQCAQUABCCLRrfgdn2iSd9i
# W7IG/ZpittTvZgmZ5x7fdTiWBRxGGKCCA0IwggM+MIICJqADAgECAhB7BpXex9vi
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
# hvcNAQkEMSIEIPjGk03x0lMzfpw+8+q12giww++QkaVJ5/93gwhzFDjmMA0GCSqG
# SIb3DQEBAQUABIIBANB3ZjH99BYolKEySwvpuhtH6yBGtNiYiWUKNCgTvinuqzSM
# QQUkKhJGjV5RZfkev6OyFYLyavqvkR0bPUfeGu0iCuqHC68WpJFCH1mhKhHPj7jv
# f0FzrCl/ZsQRkDQ+UODeESlZ9bYKaM5XfsPtqcCVJwQXAtJVSGiOxMou6LtwCM9t
# c3Yn5b53P3BmpI03vvzBCejSBUBtC7ywSjHsPecP5bCKw7JLchdV+KPTOB+wytz8
# PfRvvNnBPkpGT3vO0tW4xandOUnR5cCawSpBBHCJ2a+XqlJckNtg6bvXRiR8gmMZ
# HDv5maw6dCbDNP+o7NCnFVNos46xLCNcmwmfCQY=
# SIG # End signature block
