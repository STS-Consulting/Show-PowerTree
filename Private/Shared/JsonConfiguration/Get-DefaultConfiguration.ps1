function Get-DefaultConfiguration {
    [CmdletBinding()]
    param()

    return @{
        Shared     = @{
            ShowConnectorLines     = $true
            ShowExecutionStats     = $true
            ShowConfigurations     = $true
            LineStyle              = 'Unicode'
            OpenOutputFileOnFinish = $true
        }
        FileSystem = @{
            MaximumDepth       = -1 # -1 means no depth limit
            ExcludeDirectories = @()
            Files              = @{
                ExcludeExtensions = @()
                IncludeExtensions = @()
                FileSizeMinimum   = '-1kb'
                FileSizeMaximum   = '-1kb'
            }
            Sorting            = @{
                By          = 'Name'
                SortFolders = $false
            }
            HumanReadableSizes = $true
        }
        Registry   = @{
            MaximumDepth = -1 # -1 means no depth limit
            ExcludeKeys = @()
        }
    }
}

# SIG # Begin signature block
# MIIF6QYJKoZIhvcNAQcCoIIF2jCCBdYCAQExDzANBglghkgBZQMEAgEFADB5Bgor
# BgEEAYI3AgEEoGswaTA0BgorBgEEAYI3AgEeMCYCAwEAAAQQH8w7YFlLCE63JNLG
# KX7zUQIBAAIBAAIBAAIBAAIBADAxMA0GCWCGSAFlAwQCAQUABCC1NcSSz+4/GmYJ
# L4Hb5pzoZ8ax4tQ6ARVS7+dZVGLx5aCCA0IwggM+MIICJqADAgECAhB7BpXex9vi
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
# hvcNAQkEMSIEINFBWHuU5gKzGxnFRFQvwXmjMk5KcsQkUMDQt4hv2hZHMA0GCSqG
# SIb3DQEBAQUABIIBAJCXW8PsQPUFM8LbbpHfJG2hyaUg/qsNxLcJZJLsZpXpgQoU
# J/ZTqNPnIlYgKYUf4Bj88CbQOqVZckPrnOwm8ub3wAoohGDFFMWXV8JYxzsyXqO2
# 64TkyjKyyqH+qGFebaWGWLo2qCDpCUrmf6WSixQyBxD8YKV7uwPOt1jZa6rmw00k
# 1uvjTFATd2ayZLRN8VMFmEyWEASr0BHR8E82SYI87I/PgKsfGjDStnWx2fOZRMLC
# 6ZUrU+YJuvPvM76ui9qgcEYEKOI24qnCz1eiVn7GQdV8W1Ir3oxmwcaxU/0YZ+DZ
# EVFQTMReEPZTEMtd3Tow2oje68oY64AK0QDAYRA=
# SIG # End signature block
