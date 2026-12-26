function ConvertTo-Bytes {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [AllowNull()]
        [AllowEmptyString()]
        [string]$SizeString = '-1'
    )

    if ($null -eq $SizeString -or $SizeString -eq '') {
        return -1
    }

    # Check for special case of negative values with units (like "-1kb") - these are used for default/inactive values
    if ($SizeString -match '^-\d+\s*(b|kb|mb|gb|tb)$') {
        return -1
    }

    # Check for special case of just a negative number (like -1)
    if ($SizeString -match '^-\d+$') {
        return [long]$SizeString
    }

    # Normalize any decimal separator to a period first
    $normalizedSizeString = $SizeString -replace '[,;]', '.'

    # Try to match a pattern for size with unit
    # Format is a number (possibly with decimal) followed by an optional unit (b, kb, mb, gb, tb)
    if ($normalizedSizeString -match '^\s*(\d+(?:\.\d+)?)\s*(b|kb|mb|gb|tb)?\s*$') {
        $value = [double]$Matches[1]

        # Default unit is bytes
        $unit = if ($Matches.Count -gt 2 -and $Matches[2]) { $Matches[2].ToLower() } else { 'b' }

        # Calculate size in bytes based on unit
        switch ($unit) {
            'b' { $value = $value }
            'kb' { $value = $value * 1KB }
            'mb' { $value = $value * 1MB }
            'gb' { $value = $value * 1GB }
            'tb' { $value = $value * 1TB }
        }

        return [long]$value
    }

    # If no match, return -1 (invalid format)
    Write-Warning "Invalid size format: '$SizeString'. Expected format is a number followed by optional unit (B, KB, MB, GB, TB)."
    return -1
}

# SIG # Begin signature block
# MIIF6QYJKoZIhvcNAQcCoIIF2jCCBdYCAQExDzANBglghkgBZQMEAgEFADB5Bgor
# BgEEAYI3AgEEoGswaTA0BgorBgEEAYI3AgEeMCYCAwEAAAQQH8w7YFlLCE63JNLG
# KX7zUQIBAAIBAAIBAAIBAAIBADAxMA0GCWCGSAFlAwQCAQUABCCN40vDKpw1Vr+W
# JwIQuPv0MWwXPabBWZz42eiC/fw2hKCCA0IwggM+MIICJqADAgECAhB7BpXex9vi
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
# hvcNAQkEMSIEICehP9YTLC2hiWrfnJ0ZAFmj6n6juvBG0p39+MUDfREPMA0GCSqG
# SIb3DQEBAQUABIIBANm9ZVs4NdzEpBpZht9FXnpE9K0j4x3GlP37R1B5zP4yo71Q
# xJQZ9/Khfyk3km4ChXI0vHy+9KWmS9KX2srTfcXTxp8OPCpikaIFYC7yzXPRbCit
# 71iuc3ZTXGBQFyVgE4cfS+bwGLZqvARmEznwKDeCzCTRvcasj6+aSUPM3oSmpmmh
# hmgps2MMksG3J4XOfYcozF7UJUp+uv6UytZtHtpy2mnJuOQDHpGBRRj6qh9do8/G
# hC2xmW2i16rht4tXLUl0/fousMaI9LGn0ZHQXYMfIPwbhQIk23OQUwhLZt1LZiex
# SKgC4UKT+Fw2c7ibpyYyP+eYmqRzSRTfbJmM8rg=
# SIG # End signature block
