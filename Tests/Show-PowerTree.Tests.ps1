

Describe 'Show-PowerTree Module' {
    BeforeAll {
        $sut = Join-Path -Path $PSScriptRoot -ChildPath '..\Show-PowerTree.psd1'
        Import-Module -Name $sut -Force -ErrorAction Stop -Scope Global
    }

    Context 'Validation' {
        It 'Can Import Module' {
            $module = Get-Module -Name Show-PowerTree
            $module | Should -Not -BeNullOrEmpty
        }

        It 'Exports Show-PowerTree' {
            Get-Command -Module Show-PowerTree -Name Show-PowerTree | Should -Not -BeNullOrEmpty
        }

        It 'Exports Edit-PowerTreeConfiguration' {
            Get-Command -Module Show-PowerTree -Name Edit-PowerTreeConfiguration | Should -Not -BeNullOrEmpty
        }
    }

    Context 'Configuration' {
        It 'Returns preferred PowerTree.config.json as first path' {
            $paths = & (Get-Module -Name Show-PowerTree) { Get-ConfigurationPaths }
            $paths | Should -Not -BeNullOrEmpty
            $firstPath = $paths[0]
            $firstPath | Should -Match '(\\|\/)\.PowerTree(\\|\/)PowerTree\.config\.json$'
        }
    }

    Context 'Execution' {
        It 'Show-PowerTree Runs Without Error' {
            { Show-PowerTree -Depth 0 } | Should -Not -Throw
        }
    }
}

# SIG # Begin signature block
# MIIF6QYJKoZIhvcNAQcCoIIF2jCCBdYCAQExDzANBglghkgBZQMEAgEFADB5Bgor
# BgEEAYI3AgEEoGswaTA0BgorBgEEAYI3AgEeMCYCAwEAAAQQH8w7YFlLCE63JNLG
# KX7zUQIBAAIBAAIBAAIBAAIBADAxMA0GCWCGSAFlAwQCAQUABCAdG+vYmQbkmi48
# W8mBmrluwuGP51WyAtHeSE/UbUdWAqCCA0IwggM+MIICJqADAgECAhB7BpXex9vi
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
# hvcNAQkEMSIEIAr5ZmeFobJYOPUmyBAv9EaiE/TSZurOApoi8thpBEzeMA0GCSqG
# SIb3DQEBAQUABIIBAMFKGLDj+p3AIa+uO/fZsRwCxl5ju1acNwIS0CkjWfLDZZ1j
# sNGHjymPC13RQ5Q5rwyh6TkdvxE8D9lpo7emOYDSFMDIKsBfg6xNCagau32ingKT
# 9NeHtPKKIthEDXRe4P0SZ4333SKGufIh50t7hLr2S+xnl0iWhlmQQrPWe1BgMPIH
# N1VeNX943DhKLOcUseHyqWk0sJqcmV3IPtp0/Xg6GaHTQImy1Xk9Zo8vvNRfOD6U
# 4lrgf8za5LhOJWyQleEWlN2yenyjbmGMZQQpytQ/hYW8D8uPTythvgga2XzRbeNk
# HuiiN3mtURsR4nw6l/qolG/xhVqhpkngNjqm1W0=
# SIG # End signature block
