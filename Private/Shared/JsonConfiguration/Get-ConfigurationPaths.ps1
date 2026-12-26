function Get-ConfigurationPaths {
    [CmdletBinding()]
    param()

    $preferredPath = if ($IsWindows -or $null -eq $IsWindows) {
        "$env:USERPROFILE\.PowerTree\PowerTree.config.json"
    } else {
        "$env:HOME/.PowerTree/PowerTree.config.json"
    }

    $legacyPath = if ($IsWindows -or $null -eq $IsWindows) {
        "$env:USERPROFILE\.PowerTree\config.json"
    } else {
        "$env:HOME/.PowerTree/config.json"
    }

    return @(
        $preferredPath,
        "$env:USERPROFILE\.Settings\PowerTree\PowerTree.config.json",
        "$PSScriptRoot\PowerTree.config.json",
        "$PSScriptRoot\..\PowerTree.config.json",
        "$PSScriptRoot\..\..\PowerTree.config.json",
        $legacyPath
    ) | Where-Object { -not [string]::IsNullOrWhiteSpace($PSItem) }
}

# SIG # Begin signature block
# MIIF6QYJKoZIhvcNAQcCoIIF2jCCBdYCAQExDzANBglghkgBZQMEAgEFADB5Bgor
# BgEEAYI3AgEEoGswaTA0BgorBgEEAYI3AgEeMCYCAwEAAAQQH8w7YFlLCE63JNLG
# KX7zUQIBAAIBAAIBAAIBAAIBADAxMA0GCWCGSAFlAwQCAQUABCDRsNHVCWdF0EXp
# umjSd9nw07Oy6q7brAgHyJbAbsWg56CCA0IwggM+MIICJqADAgECAhB7BpXex9vi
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
# hvcNAQkEMSIEIDzpd0tijwoPaXYXi8jFyk5Gn5Uf07+Uq0Ie05MEeDgMMA0GCSqG
# SIb3DQEBAQUABIIBAKa0DQuK6vc7nJSwclj+tY1Qqx8TkAQK0T6RCDptAxC7INkL
# R902lyRRhhuFk2JB4hIG1kNYIUwg5rwx0wx7C5Rp5ZXEEHud/EJWnslyXLwV+Kdm
# 4kICexT04B0AOtmafgY1SHWIFKt7xKixmtF5qnh/04HtAtoze6gpSBWbth0sAvPK
# yd3OSsqY004JgE1iE/bXNQEYXCKgf5Smvhyt8G45dX4CcGvkPjLzAK8feO5o/A1z
# dNSGobyXYaxL9jeo8kAYWDCJcGv7N6dwhsH5cu6fQrJzvo1RkBLTYPcVe651uv9R
# QeJ/24/yApuqs0vbCtc7yezu/FKVO7g20NoXgiQ=
# SIG # End signature block
