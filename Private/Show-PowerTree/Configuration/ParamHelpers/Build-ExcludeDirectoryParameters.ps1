
function Build-ExcludedDirectoryParameters {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [string[]]$CommandLineExcludedDirectory = @(),
        [Parameter(Mandatory = $false)]
        [hashtable]$Settings
    )

    $excludedDirectories = @()

    if ($Settings -and $Settings.ExcludeDirectories -and $Settings.ExcludeDirectories.Count -gt 0) {
        $excludedDirectories += $Settings.ExcludeDirectories
    }

    if ($CommandLineExcludedDirectory -and $CommandLineExcludedDirectory.Count -gt 0) {
        foreach ($directory in $CommandLineExcludedDirectory) {
            if ($excludedDirectories -notcontains $directory) {
                # Exclude duplicates
                $excludedDirectories += $directory
            }
        }
    }

    return $excludedDirectories
}

# SIG # Begin signature block
# MIIF6QYJKoZIhvcNAQcCoIIF2jCCBdYCAQExDzANBglghkgBZQMEAgEFADB5Bgor
# BgEEAYI3AgEEoGswaTA0BgorBgEEAYI3AgEeMCYCAwEAAAQQH8w7YFlLCE63JNLG
# KX7zUQIBAAIBAAIBAAIBAAIBADAxMA0GCWCGSAFlAwQCAQUABCDDjtr8bi7ReRlC
# nN00t8GmMQcU3ZYd8ZaLKOddEqZtd6CCA0IwggM+MIICJqADAgECAhB7BpXex9vi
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
# hvcNAQkEMSIEIE/N0M2dazR3sl0ezpHvlGf80S1tWy2GCyaAJ9jHu53XMA0GCSqG
# SIb3DQEBAQUABIIBAFKyXoVeZ+/zi0tup8vK16eBZ71e2PNE/2mEi6a7FEPcoB79
# EINS9iSwW8MO9jUR9n7JddTGgtzYMnsiIhph5Rg7Y2LtoD4RlAUPXGaVogqUiIZY
# TLo5y8ZVjAHsAooO9vU6ZCbqtXlMjy9yyp0nuR49p5pm/Q9rKXxLPGblbLXCE9tG
# vOWIDvnca40pPwjFhjcYtNKp2zj583LH4fmGxR96ElJV0TUvb41lBSa8T8c02ze9
# dIZq37zQyAjXrv9MAg+yzZ8MAojEEjfCpvT9CTEn9fvg3liNyRtDwStc+/EKeOOr
# +6NSprrFl9T0gGjNkNZ9bBz6d2MN+HC8wyoUUzQ=
# SIG # End signature block
