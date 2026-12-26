function Get-SizeColor {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [long]$Bytes
    )

    $result = @{
        ConsoleColor = 'Green'
        AnsiColor    = $null
    }

    if ($null -ne $global:PSStyle) {
        $result.AnsiColor = $global:PSStyle.Foreground.Green
    }

    if ($Bytes -ge 100MB) {
        $result.ConsoleColor = 'Red'
        if ($null -ne $global:PSStyle) { $result.AnsiColor = $global:PSStyle.Foreground.Red }
    } elseif ($Bytes -ge 10MB) {
        $result.ConsoleColor = 'DarkYellow'
        if ($null -ne $global:PSStyle) { $result.AnsiColor = $global:PSStyle.Foreground.Yellow }
    } elseif ($Bytes -ge 1MB) {
        $result.ConsoleColor = 'Blue'
        if ($null -ne $global:PSStyle) { $result.AnsiColor = $global:PSStyle.Foreground.Blue }
    } elseif ($Bytes -ge 100KB) {
        $result.ConsoleColor = 'Cyan'
        if ($null -ne $global:PSStyle) { $result.AnsiColor = $global:PSStyle.Foreground.Cyan }
    }

    return [PSCustomObject]$result
}

# SIG # Begin signature block
# MIIF6QYJKoZIhvcNAQcCoIIF2jCCBdYCAQExDzANBglghkgBZQMEAgEFADB5Bgor
# BgEEAYI3AgEEoGswaTA0BgorBgEEAYI3AgEeMCYCAwEAAAQQH8w7YFlLCE63JNLG
# KX7zUQIBAAIBAAIBAAIBAAIBADAxMA0GCWCGSAFlAwQCAQUABCAeQubLuul4c9/4
# kQK7+pMFjaVnjmLXp1WvfvbchM5XoaCCA0IwggM+MIICJqADAgECAhB7BpXex9vi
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
# hvcNAQkEMSIEIMSQVrvrmFWZOhvpnASVvQOOV9l3W7RcKrrmzC1ACNWPMA0GCSqG
# SIb3DQEBAQUABIIBAFNEB960s/uGxrBr08/xTd7Zeu0pJtNEuLURLqASd5yIifa/
# uXe4FgaE0KvkfCpVh7LM6fE9qHMlcMaCzsrWSaUjeFkU2zKysJDEKCtaaLh4XZ/C
# GkGXfParCL6xzydvcv6MnJo24qlEwYiOGzbWPP4Au3uDwvrrmzfVdrFbGtuG3eqw
# 5ljeiC/Ubue34VAWLiv4dFCEWjhRpZ1EmsqB85BPtiyzzhyTCuY1j1beAaXh/Xtj
# nJLDH2DPXFtV8SSQBvdWzj9oYy+zUaNlBPLxp7aNO4W0nqn5ixWXFnG/SOb9UKiC
# pFMBc541+VVndOwJ3kXeF+ovV5ZAAvRXGtcZkYU=
# SIG # End signature block
