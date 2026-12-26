function Initialize-PowerTreeClasses {
    [CmdletBinding()]
    param()

    # Get the content of the Classes.ps1 file
    $classesPath = Join-Path -Path $PSScriptRoot -ChildPath "Classes.ps1"
    $classesContent = Get-Content -Path $classesPath -Raw

    # Execute the classes definition in the current scope
    . ([ScriptBlock]::Create($classesContent))

    # Force reload by creating test instances
    try {
        # Remove any existing types from the session if they exist
        if ([System.AppDomain]::CurrentDomain.GetAssemblies() |
            Where-Object { $PSItem.GetTypes() | Where-Object { $PSItem.Name -eq 'TreeConfig' } }) {
            Write-Verbose -Message "Existing TreeConfig type found, forcing refresh"
        }

        $null = [TreeConfig]::new()
        $null = [TreeStats]::new()
        Write-Verbose -Message "PowerTree classes initialized successfully"
        return $true
    } catch {
        Write-Error "Failed to initialize PowerTree classes: $PSItem"
        return $false
    }
}

# Run the initialization immediately when this module loads
$null = Initialize-PowerTreeClasses

# SIG # Begin signature block
# MIIF6QYJKoZIhvcNAQcCoIIF2jCCBdYCAQExDzANBglghkgBZQMEAgEFADB5Bgor
# BgEEAYI3AgEEoGswaTA0BgorBgEEAYI3AgEeMCYCAwEAAAQQH8w7YFlLCE63JNLG
# KX7zUQIBAAIBAAIBAAIBAAIBADAxMA0GCWCGSAFlAwQCAQUABCAaNtFADMFAVPBK
# uLV3NRmpq8KCUQU7iQXStlztIGh5vqCCA0IwggM+MIICJqADAgECAhB7BpXex9vi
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
# hvcNAQkEMSIEIMjjoydmWuHzXUD1y5topQ4rpQ5N759h9HkJS8RGOtVBMA0GCSqG
# SIb3DQEBAQUABIIBADGbPXRvqKtWo9qjAuIuUlx3vswtJCfn6w4QcqKJUVqk3o0G
# ORoDNXuMEjTW0xB2eygt8KhxE5phIHxYcVMakk68eeWj06Y7+ZPlojw2tZu2N2xt
# 7I80lYAupCQlmHyaoYGRFmRJ6QyFLiZ4zGmRkW8hOpkAO/oF3peClh7YbQesVTRK
# dJEgUOiQfJt3DJ/8mOgUubwbM+J1ZKsHYuu8D5JSbgE8RFC5/q1lMNc5c7TOjpYW
# kg7SBy/EP9s4caFw5HFTvJOhfJ2PPY2IXGtk969dpnD6Lf+EvF3rmRj8X/0J1aEg
# wOxBUj9MGx2toUfPvbyPxsVXCSLjyLoLyIWqspI=
# SIG # End signature block
