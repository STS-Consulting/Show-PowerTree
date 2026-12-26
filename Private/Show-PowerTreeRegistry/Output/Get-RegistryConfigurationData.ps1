function Get-RegistryConfigurationData {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [TreeRegistryConfig]$TreeRegistryConfiguration
    )

    $configurationData = @()

    $sortByText = if ($TreeRegistryConfiguration.SortValuesByType) { 'Type' } else { 'Registry Order' }
    $direction = if ($TreeRegistryConfiguration.SortDescending) { 'Descending' } else { 'Ascending' }
    $configurationData += @{ Key = 'Sort By'; Value = "$sortByText $direction" }

    $dataTypeText = if ($TreeRegistryConfiguration.UseRegistryDataTypes) {
        'REG_SZ, REG_DWORD, etc.'
    } else {
        'String, DWord, etc.'
    }
    $configurationData += @{ Key = 'Type Format'; Value = $dataTypeText }
    $configurationData += @{ Key = 'NoValues'; Value = $TreeRegistryConfiguration.NoValues }
    $configurationData += @{ Key = 'DisplayItemCounts'; Value = $TreeRegistryConfiguration.DisplayItemCounts }
    $configurationData += @{ Key = 'SortValuesByType'; Value = $TreeRegistryConfiguration.SortValuesByType }

    if ($TreeRegistryConfiguration.MaximumDepth -ne -1) {
        $configurationData += @{ Key = 'Maximum Depth'; Value = $TreeRegistryConfiguration.MaximumDepth }
    } else {
        $configurationData += @{ Key = 'Maximum Depth'; Value = 'Unlimited' }
    }

    if ($TreeRegistryConfiguration.Include -and $TreeRegistryConfiguration.Include.Count -gt 0) {
        $configurationData += @{ Key = 'Include (Values)'; Value = ($TreeRegistryConfiguration.Include -join ', ') }
    } else {
        $configurationData += @{ Key = 'Include (Values)'; Value = 'None' }
    }

    if ($TreeRegistryConfiguration.Exclude -and $TreeRegistryConfiguration.Exclude.Count -gt 0) {
        $configurationData += @{ Key = 'Exclude (Keys/Values)'; Value = ($TreeRegistryConfiguration.Exclude -join ', ') }
    } else {
        $configurationData += @{ Key = 'Exclude (Keys/Values)'; Value = 'None' }
    }


    $maxKeyLength = ($configurationData | ForEach-Object { $PSItem.Key.Length } | Measure-Object -Maximum).Maximum + 1

    $formattedData = $configurationData | ForEach-Object {
        $paddedKey = $PSItem.Key.PadRight($maxKeyLength)
        "$paddedKey $($PSItem.Value)"
    }

    return $formattedData
}

# SIG # Begin signature block
# MIIF6QYJKoZIhvcNAQcCoIIF2jCCBdYCAQExDzANBglghkgBZQMEAgEFADB5Bgor
# BgEEAYI3AgEEoGswaTA0BgorBgEEAYI3AgEeMCYCAwEAAAQQH8w7YFlLCE63JNLG
# KX7zUQIBAAIBAAIBAAIBAAIBADAxMA0GCWCGSAFlAwQCAQUABCCElwu++Z5LN2Zo
# gSsNlo14ZDD18mE7MX4XQB0w1b/NfKCCA0IwggM+MIICJqADAgECAhB7BpXex9vi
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
# hvcNAQkEMSIEILqENDZL6PzP0ccgsgmiJ6dW0cVMk0dVWw5mc35bU+/UMA0GCSqG
# SIb3DQEBAQUABIIBAEnt1r9nFoY48f+L6IYl+IhASbB1mvYDgoUCESAtq0NRS2Id
# 9rqVaVnhPHqdQ5nLPipagMSMLjW6XWziWywzlP9xr3ZOPWsP59po+cbHjq0XtqTR
# KPtkgArRoDGPix2zJq58eikcKEhX+sX/dqVuPC7ivSVUIv1SXPyu9oVqjSL+TgY7
# RoC2/54BgXCzaAAt0bGGo+6+N2oYFGKFCym349K8FX0xQWnaBcHuMns/SeKn1ezV
# rK6il2+qiV5soWv649XkGT85D+dhrrRpeSCL6ByBFTJny+2FEDr0KavIEJeklN8/
# eTKbyjTPQiayzc4hPLFl6EPZKbrLhMOxVWg7zhA=
# SIG # End signature block
