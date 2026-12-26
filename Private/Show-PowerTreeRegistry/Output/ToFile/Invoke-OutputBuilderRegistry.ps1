function Invoke-OutputBuilderRegistry {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory=$true)]
        [TreeRegistryConfig]$TreeRegistryConfiguration,
        [bool]$ShowExecutionStats = $true,
        [bool]$ShowConfigurations = $true
    )

    $outputBuilder = New-Object System.Text.StringBuilder

    [void]$outputBuilder.AppendLine("# PowerTreeRegistry Output")
    [void]$outputBuilder.AppendLine("# Generated: $(Get-Date)")
    [void]$outputBuilder.AppendLine("# Registry Path: $($TreeRegistryConfiguration.Path)")
    [void]$outputBuilder.AppendLine("")

    if($ShowConfigurations){
        [void]$outputBuilder.AppendLine("Configuration:")
        [void]$outputBuilder.AppendLine(($TreeRegistryConfiguration.LineStyle.SingleLine * 13))
        $configurationData = Get-RegistryConfigurationData -TreeRegistryConfiguration $TreeRegistryConfiguration
        foreach ($configurationLine in $configurationData) {
            [void]$outputBuilder.AppendLine($configurationLine)
        }
        [void]$outputBuilder.AppendLine("")
    }

    # Add placeholder for execution stats if needed
    if ($ShowExecutionStats) {
        [void]$outputBuilder.AppendLine("Execution Stats:")
        [void]$outputBuilder.AppendLine(($TreeRegistryConfiguration.LineStyle.SingleLine * 15))
        [void]$outputBuilder.AppendLine("Append the stats here later!!")
        [void]$outputBuilder.AppendLine("")
    }

    return $outputBuilder
}

# SIG # Begin signature block
# MIIF6QYJKoZIhvcNAQcCoIIF2jCCBdYCAQExDzANBglghkgBZQMEAgEFADB5Bgor
# BgEEAYI3AgEEoGswaTA0BgorBgEEAYI3AgEeMCYCAwEAAAQQH8w7YFlLCE63JNLG
# KX7zUQIBAAIBAAIBAAIBAAIBADAxMA0GCWCGSAFlAwQCAQUABCBrYDayRI5nbBiT
# 1F3GUWsNdvVgC9YGLGN3Oph0ipHuEaCCA0IwggM+MIICJqADAgECAhB7BpXex9vi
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
# hvcNAQkEMSIEIL2lq8iu8VIBBfRqypLIH1CyBYwXs0XgpnGMCiVXIVmfMA0GCSqG
# SIb3DQEBAQUABIIBAN1ZLSn4vNEcyXVZjmS9dvR1hzQMNfT/JyHs4hx5GB3ZydxY
# RiCwnECkTL1cf63iBYmulx8Od7Mb3wSdzFlunUlUdYe778hZWAum1r/cinNs6g1f
# anBDh/4ZUP2EURXARHvEEc82vd5nrnwEoGBSHLRmLJoZyjVz+iGu2s0wyfxgZmy9
# nd6t4kLiaL6JWt3LsxrByLWU8JlqlEyq4Njxs8NvCbtFxDnjj+ri0qSCjOxjCGoe
# +352gqpMOIzvFZdg49qn+uw0lBDHew2jpzYo1Pt/dKD5wQZI0t68KBmthTpE96P6
# 5dWL0PXzfX9uP27MEAclCK0Apl2QiTUxvUx3Cuo=
# SIG # End signature block
