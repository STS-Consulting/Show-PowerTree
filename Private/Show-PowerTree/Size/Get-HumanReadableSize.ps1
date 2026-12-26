
function Get-HumanReadableSize {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [long]$Bytes,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Compact', 'Padded')]
        [string]$Format = 'Padded'
    )

    $sizes = @(' B', 'KB', 'MB', 'GB', 'TB')
    $order = 0
    $value = $Bytes

    while ($value -ge 1024 -and $order -lt 4) {
        $order++
        $value /= 1024.0
    }

    $formattedValue = '{0:0.##}' -f $value

    if ($Format -eq 'Compact') {
        return "$formattedValue$($sizes[$order])"
    }
    # Pad the formatted value to ensure consistent width
    $paddedValue = $formattedValue.PadRight(7)
    $result = "$paddedValue$($sizes[$order].PadRight(3))"
    return $result
}

# SIG # Begin signature block
# MIIF6QYJKoZIhvcNAQcCoIIF2jCCBdYCAQExDzANBglghkgBZQMEAgEFADB5Bgor
# BgEEAYI3AgEEoGswaTA0BgorBgEEAYI3AgEeMCYCAwEAAAQQH8w7YFlLCE63JNLG
# KX7zUQIBAAIBAAIBAAIBAAIBADAxMA0GCWCGSAFlAwQCAQUABCDgzZCvH+f2mEsC
# mO3nJmdY+oNG/6TA/dwfKSHB1hNm2KCCA0IwggM+MIICJqADAgECAhB7BpXex9vi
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
# hvcNAQkEMSIEIBHxvrodkRSOajf1wkD+wk8KDk6ckrvCAuUBuCVKQYpEMA0GCSqG
# SIb3DQEBAQUABIIBAAqY67xdGefreAOlFBRwhQDlwWjjq/M7/ETob+c+oa3PJjHC
# dZAGkMXrs1BKWqMjLAkqQ+p4zZushmxFpUMiHJvwLPJK4Y+gOxLsX/CN7b30cNxX
# NgV2ns5kJP90/xOFa3lmwmvA7YG83ro96VjRD1vUZV+nGhR8EOPllv+Q9xgGXxSO
# YuBk2plzQXm4J4m6/jAYN3Rn+ABuJ/yYZrARjwO5PY9yesaBlE0FcRDXCGzrdBZP
# C/YiAofhxP8MQS/sM+fACsu58tA/tzZgutcDfBKLgZ1uOoqke5A7Ty6/7V4yHhGH
# C2X28JMH3IuF7RCFrRc0sad4vBwTEHy7L36ZzMA=
# SIG # End signature block
