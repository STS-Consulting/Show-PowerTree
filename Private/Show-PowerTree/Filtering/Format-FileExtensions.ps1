function Format-FileExtensions {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [string[]]$Extensions
    )

    $formattedExtensions = @()

    foreach ($currentExtension in $Extensions) {
        if ([string]::IsNullOrWhiteSpace($currentExtension)) { continue }

        $extension = $currentExtension.Trim().ToLower()

        if ($extension.StartsWith('*.')) {
            # Already in correct format (*.extension)
            $formattedExtensions += $extension
        } elseif ($extension.StartsWith('.')) {
            # If it starts with a dot, prepend *
            $formattedExtensions += "*$extension"
        } elseif ($extension.StartsWith('*')) {
            # If it starts with * but not with *., insert a dot after *
            $formattedExtensions += "*.$($extension.Substring(1))"
        } else {
            # Otherwise, prepend "*."
            $formattedExtensions += "*.$extension"
        }
    }

    return $formattedExtensions
}

# SIG # Begin signature block
# MIIF6QYJKoZIhvcNAQcCoIIF2jCCBdYCAQExDzANBglghkgBZQMEAgEFADB5Bgor
# BgEEAYI3AgEEoGswaTA0BgorBgEEAYI3AgEeMCYCAwEAAAQQH8w7YFlLCE63JNLG
# KX7zUQIBAAIBAAIBAAIBAAIBADAxMA0GCWCGSAFlAwQCAQUABCAA0N86o/hIWu+O
# 4YRtWl3EP46RCpkalSZaGQN8bWGFvKCCA0IwggM+MIICJqADAgECAhB7BpXex9vi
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
# hvcNAQkEMSIEIKzP13ruIBQzsxfqC0M6pvEED/Gzh+TlmYNz+lrzzpkqMA0GCSqG
# SIb3DQEBAQUABIIBAGveZ92M/MC2yeY4KH0ltsjStntcSLNhtJ0DSnSILzdSNfOc
# d8VpU6fnIO1pBA/jURMg4gNglS1E05DMaWIjrkip3YCkz2lJryoGlbRkjZ4Wucrg
# nJtpwxd+jAgPtN0U+z9/ju1hA4MC+zmiztjkOS8ap4qQhseEf8o3UdaHMdOPPL7N
# 2kUuto2dPuDG2MOpd67zNKOQk3x17vi8VsE49QGKfsjVD+Z4qTS3hwOgt0EFrxpc
# 5kdP5griw57K3x+V/WK8Kkm0dLopuYKrYqCZ57MFul3LwZDn/dLHrkrrUJFYd79O
# IT/7F7wmY/O1SVFgrsO0qznlbkJPHHYq7LDflsE=
# SIG # End signature block
