function Write-ConfigurationToHost {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [object]$Configuration
    )

    $outFile = $Configuration.OutFile
    $configurationData = @()

    # Don't show configuration if we're outputting to a file
    if (-not [string]::IsNullOrEmpty($outFile)) {
        return
    }

    if ($Configuration -is [TreeRegistryConfig]) {
        $configurationData = Get-RegistryConfigurationData -TreeRegistryConfiguration $Configuration
        $lineStyle = $Configuration.LineStyle.SingleLine
    } elseif ($Configuration -is [TreeConfig]) {
        $configurationData = Get-TreeConfigurationData -TreeConfiguration $Configuration
        $lineStyle = '─'
    } else {
        Write-Error 'Invalid configuration type. Expected TreeConfig or TreeRegistryConfig.' -ErrorAction Stop
    }

    Microsoft.PowerShell.Utility\Write-Information -MessageData ' ' -InformationAction Continue
    if ($null -ne $global:PSStyle -and $null -ne $global:PSStyle.Formatting -and $null -ne $global:PSStyle.Formatting.TableHeader) {
        $headerColor = $global:PSStyle.Formatting.TableHeader
        $configurationColor = $global:PSStyle.Foreground.Green
        $resetColor = $global:PSStyle.Reset

        Microsoft.PowerShell.Utility\Write-Information -MessageData "$headerColor`Configuration$resetColor" -InformationAction Continue
        Microsoft.PowerShell.Utility\Write-Information -MessageData "$headerColor$($lineStyle * 13)$resetColor" -InformationAction Continue
        Write-Verbose -Message 'Some settings might be sourced from the configuration file (PowerTree.config.json)'

        # Display configuration data
        foreach ($configurationLine in $configurationData) {
            Microsoft.PowerShell.Utility\Write-Information -MessageData "$configurationColor$configurationLine$resetColor" -InformationAction Continue
        }
    } else {
        # Fallback to plain text if PSStyle is somehow missing (though unlikely in PS 7.5+)
        Microsoft.PowerShell.Utility\Write-Information -MessageData 'Configuration' -InformationAction Continue
        Microsoft.PowerShell.Utility\Write-Information -MessageData ($lineStyle * 13) -InformationAction Continue
        Write-Verbose -Message 'Some settings might be sourced from the configuration file (PowerTree.config.json)'

        # Display configuration data
        foreach ($configurationLine in $configurationData) {
            Microsoft.PowerShell.Utility\Write-Information -MessageData $configurationLine -InformationAction Continue
        }
    }

    Microsoft.PowerShell.Utility\Write-Information -MessageData ' ' -InformationAction Continue
}

# SIG # Begin signature block
# MIIF6QYJKoZIhvcNAQcCoIIF2jCCBdYCAQExDzANBglghkgBZQMEAgEFADB5Bgor
# BgEEAYI3AgEEoGswaTA0BgorBgEEAYI3AgEeMCYCAwEAAAQQH8w7YFlLCE63JNLG
# KX7zUQIBAAIBAAIBAAIBAAIBADAxMA0GCWCGSAFlAwQCAQUABCAJJGKQFZA6VEyJ
# x3cHtr+2gcQUET0YT3dckynOLcZDR6CCA0IwggM+MIICJqADAgECAhB7BpXex9vi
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
# hvcNAQkEMSIEIE/HQ7XDt2tYRBA1cmjS8a/9y0Hz88/de3Y4LTVK1RgsMA0GCSqG
# SIb3DQEBAQUABIIBADHg8nTFpkDrgtIydMwQMS1qiL1wIom8ywWkUumoopXoDpx5
# riQrNETK7/5vJYuuQRBudrU/BdpGk2UaOmvlimpso9AMwRfMdkhGAF1fIKCLE5Hv
# XMlhb/ecgxQ6cu/j0o9uUuCa/dENTabRSfr4ttZiv8dHvSfSwqzFozc5qaRXdzpY
# b6aLyT5z4wMkYQ4zAu7VegYTbj/gjQIVDYkDZVJWJ0Q2t/+tLVsWwRR7ukYeH9Dl
# N2hDnYcq69GQzBdRy+EweK+H8381v/NkfaNYk4ANx87CsSymtvMd4IDVNR1RdUHn
# wyDZV/iNt5MtdK2dDgv/5PWYNOJu1ObvKmjKVCk=
# SIG # End signature block
