

# Build file parameter hashtable (for some reason we cant add the path variable here)
function Build-ChildItemFileParameters {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $false)]
        [bool]$ShowHiddenFiles,
        [Parameter(Mandatory = $false)]
        [string[]]$CommandLineIncludeExtension = @(),
        [Parameter(Mandatory = $false)]
        [string[]]$CommandLineExcludeExtension = @(),
        [Parameter(Mandatory = $false)]
        [hashtable]$FileSettings
    )

    $fileParameters = @{
        File        = $true
        ErrorAction = 'SilentlyContinue'
    }

    if ($ShowHiddenFiles) {
        $fileParameters.Add('Force', $true)
    }

    $includeExtensions = @()
    $excludeExtensions = @()

    # For Include Extensions - check if command line parameters are provided
    if ($CommandLineIncludeExtension -and $CommandLineIncludeExtension.Count -gt 0) {
        # Command-line parameters take precedence
        $includeExtensions = $CommandLineIncludeExtension
    } elseif ($FileSettings -and $FileSettings.IncludeExtensions -and $FileSettings.IncludeExtensions.Count -gt 0) {
        # Fall back to configuration file FileSettings if available
        $includeExtensions = $FileSettings.IncludeExtensions
    }

    # For Exclude Extensions - check if command line parameters are provided
    if ($CommandLineExcludeExtension -and $CommandLineExcludeExtension.Count -gt 0) {
        $excludeExtensions = $CommandLineExcludeExtension
    } elseif ($FileSettings -and $FileSettings.ExcludeExtensions -and $FileSettings.ExcludeExtensions.Count -gt 0) {
        $excludeExtensions = $FileSettings.ExcludeExtensions
    }

    # Format the extensions for PowerShell commands
    $normalizedIncludeExtension = Format-FileExtensions -Extensions $includeExtensions
    $normalizedExcludeExtension = Format-FileExtensions -Extensions $excludeExtensions

    # Add to parameters if not empty
    if ($normalizedIncludeExtension -and $normalizedIncludeExtension.Count -gt 0) {
        $fileParameters.Add('Include', $normalizedIncludeExtension)
    }

    if ($normalizedExcludeExtension -and $normalizedExcludeExtension.Count -gt 0) {
        $fileParameters.Add('Exclude', $normalizedExcludeExtension)
    }

    return $fileParameters
}

# SIG # Begin signature block
# MIIF6QYJKoZIhvcNAQcCoIIF2jCCBdYCAQExDzANBglghkgBZQMEAgEFADB5Bgor
# BgEEAYI3AgEEoGswaTA0BgorBgEEAYI3AgEeMCYCAwEAAAQQH8w7YFlLCE63JNLG
# KX7zUQIBAAIBAAIBAAIBAAIBADAxMA0GCWCGSAFlAwQCAQUABCDkUZw4dlZue9Bs
# JpnOj7Ay/Ky2I2t7iRhNQ1q6ki6SzqCCA0IwggM+MIICJqADAgECAhB7BpXex9vi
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
# hvcNAQkEMSIEIAvE0vq5nZO2CBKQXbTPSZdZLpK0ywEU0SMYeZGWAuFhMA0GCSqG
# SIb3DQEBAQUABIIBAKICIsnmWzqIp0zk34cSlmiS8f7GUkcHRanPmAOHaAnIey9E
# fwZpiNXm5NN1NeOdpz9AOibyGrUynaLvpR6IpHPUDlzE0fEITrqk/YvJGKJ4H9FZ
# 9nnE4IwgmbkddX3X9wVp9fzYEwhicxSqny5TkcvCgo+KP3G0gYlKbPRqmwBGs08G
# LKgZAfOdlaeZxbacVkpfqXY4sPvP2HLjzr7Niu87QO/l0TleQV7bU5SYAOIIP8lU
# 6SeNyaa+OAvWkdCjl0sIOtu3ndeKAf1JWA4i5WlXMvY7bJVZa/FAVkF7eVdsyo6x
# dR6QC8AoLBa2sxVoXidm2Zn/G1Ejbg6ITHgcAj4=
# SIG # End signature block
