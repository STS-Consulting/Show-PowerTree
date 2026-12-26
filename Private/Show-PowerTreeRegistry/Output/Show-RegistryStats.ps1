function Show-RegistryStats {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [RegistryStats]$RegistryStats,

        [Parameter(Mandatory = $true)]
        [System.TimeSpan]$ExecutionTime,

        [Parameter(Mandatory = $false)]
        [hashtable]$LineStyle = @{ SingleLine = '-' },

        [Parameter(Mandatory = $false)]
        [System.Text.StringBuilder]$OutputBuilder = $null
    )

    $formattedTime = Format-ExecutionTime -ExecutionTime $ExecutionTime

    $headers = @(
        'Keys',
        'Values',
        'Total Items',
        'Maximum Depth',
        'Execution Time'
    )

    $totalItems = $RegistryStats.KeysProcessed + $RegistryStats.ValuesProcessed

    $values = @(
        $RegistryStats.KeysProcessed,
        $RegistryStats.ValuesProcessed,
        $totalItems,
        $RegistryStats.MaximumDepthReached,
        $formattedTime
    )

    $spacing = '    '

    $headerLine = ''
    foreach ($header in $headers) {
        $headerLine += $header + $spacing
    }

    $underscoreLine = ''
    foreach ($header in $headers) {
        $underscoreLine += ($LineStyle.SingleLine * $header.Length) + $spacing
    }

    $valuesLine = ''
    for ($iteration = 0; $iteration -lt $headers.Count; $iteration++) {
        $value = $values[$iteration].ToString()
        $valuesLine += $value.PadRight($headers[$iteration].Length) + $spacing
    }

    if ($OutputBuilder -ne $null) {
        # Replace the placeholder line with actual stats using StringBuilder.Replace
        $placeholderLine = 'Append the stats here later!!'

        $statsContent = @"
$headerLine
$underscoreLine
$valuesLine
"@

        # Direct replacement without clearing the entire StringBuilder
        [void]$OutputBuilder.Replace($placeholderLine, $statsContent)
    } else {
        if ($null -ne $global:PSStyle -and $null -ne $global:PSStyle.Formatting -and $null -ne $global:PSStyle.Formatting.TableHeader) {
            $headerColor = $global:PSStyle.Formatting.TableHeader
            $resetColor = $global:PSStyle.Reset

            Write-Host ''
            Write-Host "$headerColor$headerLine$resetColor"
            Write-Host "$headerColor$underscoreLine$resetColor"
            Write-Host $valuesLine
            Write-Host ''
        } else {
            Write-Host ''
            Write-Host $headerLine -ForegroundColor Cyan
            Write-Host $underscoreLine -ForegroundColor DarkCyan
            Write-Host $valuesLine
            Write-Host ''
        }
    }
}

# SIG # Begin signature block
# MIIF6QYJKoZIhvcNAQcCoIIF2jCCBdYCAQExDzANBglghkgBZQMEAgEFADB5Bgor
# BgEEAYI3AgEEoGswaTA0BgorBgEEAYI3AgEeMCYCAwEAAAQQH8w7YFlLCE63JNLG
# KX7zUQIBAAIBAAIBAAIBAAIBADAxMA0GCWCGSAFlAwQCAQUABCDp8U8ZZNiiDLG2
# Xl/MX3qbtDgKLusCMchlD7muu3DKIaCCA0IwggM+MIICJqADAgECAhB7BpXex9vi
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
# hvcNAQkEMSIEIEpT+bF8O9IPoltKZQHfMz7bo0YbNR09J+1xks+XvsgaMA0GCSqG
# SIb3DQEBAQUABIIBAJCiaQ6RUI51sIHUzEpb11gS2p/XNaY6PycGYsjLwF/u2oOf
# 7/+vYtHuIpfZYa2e2nMhaXvarpygd/mi/FqT8evQCK4/flMcoaiLzg7/BqNRgVZb
# tcoxH9WctkGp3Zc9do6yRpGS9fgE0vLAVo8C5jLm168rTGmsnAZhVQUrcjLL93zn
# 02U1ltYBzHu0iTyReZEByyUMiKVSCBLE4KebWAnixxn3MYekPkHnIh9CMlsz6K3L
# Ho/fna0Lief0re5XhdH4c+AN4qeuK66woTpIFc2JcxY6qB3RbP4RdKDWXi34UdvK
# oGItRaHGaR7ISHy5jhZr4tHusP+evHCJHTUwwW4=
# SIG # End signature block
