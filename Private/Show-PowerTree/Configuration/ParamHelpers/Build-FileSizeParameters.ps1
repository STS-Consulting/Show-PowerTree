function Build-FileSizeParameters {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [AllowNull()]
        [string]$CommandLineMaximumSize,

        [Parameter(Mandatory = $false)]
        [AllowNull()]
        [string]$CommandLineMinimumSize,

        [Parameter(Mandatory = $false)]
        [AllowNull()]
        [string]$SettingsLineMaximumSize,

        [Parameter(Mandatory = $false)]
        [AllowNull()]
        [string]$SettingsLineMinimumSize
    )
    # Convert string values to bytes
    $commandMaximumBytes = ConvertTo-Bytes -SizeString $CommandLineMaximumSize
    $commandMinimumBytes = ConvertTo-Bytes -SizeString $CommandLineMinimumSize
    $settingsMaximumBytes = ConvertTo-Bytes -SizeString $SettingsLineMaximumSize
    $settingsMinimumBytes = ConvertTo-Bytes -SizeString $SettingsLineMinimumSize

    # Track whether values come from settings
    $maximumFromSettings = $commandMaximumBytes -lt 0
    $minimumFromSettings = $commandMinimumBytes -lt 0

    # Prefer command line values if provided
    $maximumSize = if ($commandMaximumBytes -ge 0) { $commandMaximumBytes } else { $settingsMaximumBytes }
    $minimumSize = if ($commandMinimumBytes -ge 0) { $commandMinimumBytes } else { $settingsMinimumBytes }

    # If both maximum and minimum are non-negative, validate. Also if one of the values came from the settings add it for clarity
    if ($maximumSize -ge 0 -and $minimumSize -ge 0 -and $maximumSize -lt $minimumSize) {
        $errorMessage = "Error: Maximum file size cannot be smaller than minimum file size.`n"
        $errorMessage += "  Maximum Size: $maximumSize bytes" + $(if ($maximumFromSettings) { ' (from configuration settings)' } else { '' }) + "`n"
        $errorMessage += "  Minimum Size: $minimumSize bytes" + $(if ($minimumFromSettings) { ' (from configuration settings)' } else { '' }) + "`n"

        Write-Error $errorMessage -ErrorAction Stop
    }

    return @{
        LowerBound   = $minimumSize
        UpperBound   = $maximumSize
        ShouldFilter = ($minimumSize -ge 0) -or ($maximumSize -ge 0)
    }
}

# SIG # Begin signature block
# MIIF6QYJKoZIhvcNAQcCoIIF2jCCBdYCAQExDzANBglghkgBZQMEAgEFADB5Bgor
# BgEEAYI3AgEEoGswaTA0BgorBgEEAYI3AgEeMCYCAwEAAAQQH8w7YFlLCE63JNLG
# KX7zUQIBAAIBAAIBAAIBAAIBADAxMA0GCWCGSAFlAwQCAQUABCAjilTo6g7BUuUx
# TyZePVrvvE9k366qztZlROAXufhDdaCCA0IwggM+MIICJqADAgECAhB7BpXex9vi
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
# hvcNAQkEMSIEIPhIBc+UeHYw5XRiqWBJvdW/p0OE+M9MWEypDMZD0Iw5MA0GCSqG
# SIb3DQEBAQUABIIBAIX71qTSKVIAYOkU9TatpDmdt9Py50go2z397/nUAZYUi+26
# J8uk64asd4an3aWeRrfz1R9FyTe3y6MtIarZWt150Djhg+zo+W3pVX1kxyhG85AQ
# Dtd2IIgd4rwxAuP5xxPNLjgK0UJ5hdtUmzMgI6e5WhSGB4rSmL65V86wbScS7tBg
# N4i4B7rHsV24+RueBi0VwqtX7w5rKuGjVToAvytlS+byfpHSycLQ8cX6az+XDDVr
# s/i3Wf1B3dd0vgM3fRsIps0zO06Ppcc2I5UZmts7Asy5hzWganeLK1MgbV32yRif
# MbIpPHPRWLtW2hKJxP7y4ZOBS4cfsynwzEXz0nE=
# SIG # End signature block
