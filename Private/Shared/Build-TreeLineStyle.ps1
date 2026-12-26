
function Build-TreeLineStyle {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateSet('ASCII', 'Unicode')]
        [string]$Style
    )

    $lineStyles = @{
        ASCII   = @{
            Branch                  = '+----'
            VerticalLine            = '|   '
            LastBranch              = '\----'
            Vertical                = '|'
            Space                   = '    '
            SingleLine              = '-'
            RegistryHeaderSeparator = '----         ---------'
        }
        Unicode = @{
            Branch                  = '├───'
            VerticalLine            = '│   '
            LastBranch              = '└───'
            Vertical                = '│'
            Space                   = '    '
            SingleLine              = '─'
            RegistryHeaderSeparator = '────         ─────────'
        }
    }

    return $lineStyles[$Style]
}

# SIG # Begin signature block
# MIIF6QYJKoZIhvcNAQcCoIIF2jCCBdYCAQExDzANBglghkgBZQMEAgEFADB5Bgor
# BgEEAYI3AgEEoGswaTA0BgorBgEEAYI3AgEeMCYCAwEAAAQQH8w7YFlLCE63JNLG
# KX7zUQIBAAIBAAIBAAIBAAIBADAxMA0GCWCGSAFlAwQCAQUABCA+L0rmu99yDxlb
# OaZ4z14QLSuMduZ2O/myVQmvFsbX7KCCA0IwggM+MIICJqADAgECAhB7BpXex9vi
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
# hvcNAQkEMSIEIIvN5mFQhrHHRtl0f5oYeoqYU497/5DzKW89qHpSXa+dMA0GCSqG
# SIb3DQEBAQUABIIBAHn6PH22BzPgN++0ioTvASmNwTJ2IqbbxzJ5C9GseKxbcANz
# TM+7sTcMJEkPudBTfMQac7MPU5R2tvbBEaWx7M8bFdpBizDwhAIcb6RTGNxmMmqV
# pI+z3MYcKjM254lNsSVBdLUeewl0shKwHqMdWfzioN1GJdm6t7hod2hwjvJhlX/k
# FNqM0HJj3AarsIdbF7QmsgWxGluIu/8iHSJSc/y+1qf6cl2564Tau4Fk+/PZvAbS
# wPgwx3crkSXgnJLNQfqNJnuAiLtOK7t+b49hv57P1ngyMPk77YQazSLibdUOYcPQ
# 4IVPaIlYzKTQAJ8Wd/nu/rBl9kQiyq0tjYOrbhQ=
# SIG # End signature block
