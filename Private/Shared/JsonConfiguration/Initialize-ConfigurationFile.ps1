function Initialize-ConfigurationFile {
    [CmdletBinding()]
    param()

    if ($IsWindows -or $null -eq $IsWindows) {
        $configurationDirectory = Join-Path -Path $env:USERPROFILE -ChildPath '.PowerTree'
    } else {
        $configurationDirectory = Join-Path -Path $env:HOME -ChildPath '.PowerTree'
    }

    $preferredPath = Join-Path -Path $configurationDirectory -ChildPath 'PowerTree.config.json'
    $legacyPath = Join-Path -Path $configurationDirectory -ChildPath 'config.json'

    # Check for legacy migration: if PowerTree.config.json doesn't exist, but legacy config.json exists
    if (-not (Test-Path -Path $preferredPath) -and (Test-Path -Path $legacyPath)) {
        try {
            Copy-Item -Path $legacyPath -Destination $preferredPath -Force
            Write-Verbose -Message "Migrated legacy configuration from $legacyPath to $preferredPath"
            return
        } catch {
            Write-Warning "Failed to migrate legacy configuration file: $PSItem"
        }
    }

    $configurationPaths = Get-ConfigurationPaths
    $existingConfiguration = $configurationPaths | Where-Object { Test-Path $PSItem } | Select-Object -First 1

    if ($existingConfiguration) {
        Write-Verbose -Message "Using existing configuration file: $existingConfiguration"
        return
    }

    # No configuration file exists, create one
    if (-not (Test-Path -Path $configurationDirectory)) {
        New-Item -Path $configurationDirectory -ItemType Directory -Force | Out-Null
        Write-Verbose -Message "Created directory: $configurationDirectory"
    }

    try {
        $defaultConfiguration = Get-DefaultConfiguration
        $defaultConfiguration | ConvertTo-Json -Depth 4 | Out-File -FilePath $preferredPath -Encoding utf8
        Write-Verbose -Message "Created new configuration file at: $preferredPath"
    } catch {
        Write-Warning "Failed to create configuration file: $PSItem"
    }
}

# SIG # Begin signature block
# MIIF6QYJKoZIhvcNAQcCoIIF2jCCBdYCAQExDzANBglghkgBZQMEAgEFADB5Bgor
# BgEEAYI3AgEEoGswaTA0BgorBgEEAYI3AgEeMCYCAwEAAAQQH8w7YFlLCE63JNLG
# KX7zUQIBAAIBAAIBAAIBAAIBADAxMA0GCWCGSAFlAwQCAQUABCDeVxsBdHh6XFJr
# 0xoBkf8C4YYaZwgmUMCb28m61gGvMaCCA0IwggM+MIICJqADAgECAhB7BpXex9vi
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
# hvcNAQkEMSIEIEGH/+ahrwwiaW2SWXPizbVsFA7uWWNasVZId4R9P4H9MA0GCSqG
# SIb3DQEBAQUABIIBAASrRyt499C3uReowFkSoYIIHNxfhbFxrscN/ldG3TQz32qK
# 7bnUgPT5mgEgiYM+qikQTIVwfOABxZbvqm/d7LvZkfSJ4CFs33tu3synLV/OWoHo
# SIfw5dVdJWM36zNKWHyNrq/zYbvSjEPUI++rlifPijkjng9EPp1fMLJsQVfAKvcS
# 98g0KaJXHTMquBMtc20ORfwkWAraOeZMqJQTp0Iezve/2CMb3t0izMxaBOmiRToI
# CkVDeXLRf0yuyfjz4Q2ZBxUGLyE8iB3bFgBzVvqkljpNJ9Ibray/TVPZ4kQzvhhC
# sNq/hiVq/H3bWq6NLOOjmpe1+f7XWwrFMJeKlNY=
# SIG # End signature block
