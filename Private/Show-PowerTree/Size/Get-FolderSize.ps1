function Get-FolderSize {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true, Position = 0)]
        [string]$Path,

        [Parameter()]
        [switch]$Recurse,

        [Parameter()]
        [switch]$HumanReadable
    )

    $folders = if ($Recurse) {
        Get-ChildItem -LiteralPath $Path -Directory -Recurse
    } else {
        Get-ChildItem -LiteralPath $Path -Directory
    }

    $results = foreach ($folder in $folders) {
        $size = (Get-ChildItem -LiteralPath $folder.FullName -Recurse -File -ErrorAction SilentlyContinue |
                Measure-Object -Property Length -Sum).Sum

        $readableSize = if ($HumanReadable) {
            # Convert to human-readable format
            $sizes = @(' B', 'KB', 'MB', 'GB', 'TB')
            $order = 0
            $value = $size

            while ($value -ge 1024 -and $order -lt 4) {
                $order++
                $value /= 1024.0
            }

            '{0:0.##}{1}' -f $value, $sizes[$order]
        } else {
            $size
        }

        [PSCustomObject]@{
            Folder       = $folder.FullName
            Size         = $size
            ReadableSize = $readableSize
        }
    }

    return $results | Sort-Object Size -Descending
}

# SIG # Begin signature block
# MIIF6QYJKoZIhvcNAQcCoIIF2jCCBdYCAQExDzANBglghkgBZQMEAgEFADB5Bgor
# BgEEAYI3AgEEoGswaTA0BgorBgEEAYI3AgEeMCYCAwEAAAQQH8w7YFlLCE63JNLG
# KX7zUQIBAAIBAAIBAAIBAAIBADAxMA0GCWCGSAFlAwQCAQUABCAg0RzeqZ/IWZ7L
# ZuoEDquuhnPjzIzE2xoR5pjU+cNWHaCCA0IwggM+MIICJqADAgECAhB7BpXex9vi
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
# hvcNAQkEMSIEIKln4DOX4VXdmOG8szwgzqdbBL279RTsXl5SYNJQh0WUMA0GCSqG
# SIb3DQEBAQUABIIBAMWmiDZi3k13uiXBzH2HxyAf2fW4GXqM711RrUNhtk2O5RqH
# yiiW1sPPYMmyg7cJVNo/3FsJzYBq34/1b5fm3NS5DJG9XkOKLWS3rz+el9WwKuT1
# DXof3mvZEllezXculxg6zxv3OLzOKl3P47v8+mmG3NxGfodnRVbmzy665/WCPhSM
# nX9Xefcl+jQkKxyqnW6xP6EOtUchW5NIN+i1BevBOlfEE4EomJt/ynMAg0KaAO0y
# 3tX+yTtQvjyEO3nxVG4OPuiiFrfoA0w1xttQKsSVQxe0cJqBK33LumYON3/d9YL7
# BW+n6DDX9B/XW/KDRYiTVeYXTCM8VCzKQHeUYaI=
# SIG # End signature block
