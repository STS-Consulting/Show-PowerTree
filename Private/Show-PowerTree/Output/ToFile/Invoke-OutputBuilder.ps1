function Invoke-OutputBuilder {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [TreeConfig]$TreeConfiguration,
        [bool]$ShowExecutionStats,
        [bool]$ShowConfigurations = $true
    )

    # Only create OutputBuilder if we need to save to a file
    if ([string]::IsNullOrEmpty($TreeConfiguration.OutFile)) {
        return $null
    }

    $outputBuilder = New-Object System.Text.StringBuilder

    # Add file header
    [void]$outputBuilder.AppendLine('# PowerTree Output')
    [void]$outputBuilder.AppendLine("# Generated: $(Get-Date)")
    [void]$outputBuilder.AppendLine("# Path: $($TreeConfiguration.Path)")
    if (-not [string]::IsNullOrEmpty($TreeConfiguration.OutFile)) {
        [void]$outputBuilder.AppendLine("# Output File: $($TreeConfiguration.OutFile)")
    }

    if ($ShowConfigurations) {
        # Get configuration lines for file output
        $configurationLines = Get-TreeConfigurationData -TreeConfiguration $TreeConfiguration

        foreach ($line in $configurationLines) {
            [void]$outputBuilder.AppendLine($line)
        }
    }

    if ($ShowExecutionStats) {
        [void]$outputBuilder.AppendLine('Append the stats here later!!')
    }

    return $outputBuilder
}

# SIG # Begin signature block
# MIIF6QYJKoZIhvcNAQcCoIIF2jCCBdYCAQExDzANBglghkgBZQMEAgEFADB5Bgor
# BgEEAYI3AgEEoGswaTA0BgorBgEEAYI3AgEeMCYCAwEAAAQQH8w7YFlLCE63JNLG
# KX7zUQIBAAIBAAIBAAIBAAIBADAxMA0GCWCGSAFlAwQCAQUABCAsaH0ZCyV+075I
# V2goBZTmKlm/BNlYLf4bnYgu995uk6CCA0IwggM+MIICJqADAgECAhB7BpXex9vi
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
# hvcNAQkEMSIEIFHzWeg5g/CfHYLUFPMdTFBj2+uDmqG5fQMqbEWsOOAyMA0GCSqG
# SIb3DQEBAQUABIIBAGr8jKcTVvYr/fo8wJFmZYACyDFE8/+t1ARdAVuC7sDfZSdE
# zFJ+0BeMVi0WYvX3Hq6dKoTG9lRBWQZOgdzdi6X8IBkbdGvGQyHx1mOnAxIKGSQB
# 00iXfF6Vvc5oX9vsIu5r38isFNE5JuWKTKhj69cUz9qPYhNDn/TFhtjrfKEwI3AT
# ozgtYC+BACluA2KqUd04ZtLzpKT1MfXc9+bUcQHmqLOMrjmtBmZuUU649zfl/ipj
# qXdTgMZF71ZugIAapJu52m49AwAd2e0jM/FAJOrEusp7R4JUJoljq4w431EyR7Jh
# AVocR5NkU0BEpdfnsyMMbLotmZrUDwA99znW5RQ=
# SIG # End signature block
