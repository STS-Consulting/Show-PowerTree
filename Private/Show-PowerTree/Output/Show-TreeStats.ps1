function Show-TreeStats {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [object]$TreeStats,

        [Parameter(Mandatory = $true)]
        [System.TimeSpan]$ExecutionTime,

        [Parameter(Mandatory = $false)]
        [System.Text.StringBuilder]$OutputBuilder = $null,

        [Parameter(Mandatory = $false)]
        [hashtable]$LineStyle = @{ SingleLine = '-' },

        [Parameter(Mandatory = $false)]
        [bool]$DisplaySize = $false
    )

    $formattedTime = Format-ExecutionTime -ExecutionTime $ExecutionTime

    $headers = @(
        'Files',
        'Folders',
        'Total Items',
        'Maximum Depth',
        'Total Size',
        'Execution Time'
    )

    $totalItemsPrinted = $TreeStats.FilesPrinted + $TreeStats.FoldersPrinted

    $values = @(
        $TreeStats.FilesPrinted,
        $TreeStats.FoldersPrinted,
        $totalItemsPrinted,
        $TreeStats.MaximumDepth,
        $(Get-HumanReadableSize -Bytes $TreeStats.TotalSize -Format 'Padded'),
        $formattedTime
    )

    $spacing = '    '

    $headerLine = ''
    foreach ($header in $headers) {
        $headerLine += $header + $spacing
    }

    $underscoreLine = ''
    foreach ($header in $headers) {
        $underscoreLine += $LineStyle.SingleLine * $header.Length + $spacing
    }

    $valuesLine = ''
    for ($iteration = 0; $iteration -lt $headers.Count; $iteration++) {
        $value = $values[$iteration].ToString()
        $valuesLine += $value.PadRight($headers[$iteration].Length) + $spacing
    }

    $largestFilePath = if ($null -ne $TreeStats.LargestFile) { $TreeStats.LargestFile.FullName } else { 'None' }
    $largestFileSize = if ($null -ne $TreeStats.LargestFile) { Get-HumanReadableSize -Bytes $TreeStats.LargestFile.Length -Format 'Padded' } else { '0 B' }
    $largestFolderSize = Get-HumanReadableSize -Bytes $TreeStats.LargestFolderSize -Format 'Padded'

    if ($null -ne $OutputBuilder) {
        $placeholderText = 'Append the stats here later!!'

        $statsContent = @"
$headerLine
$underscoreLine
$valuesLine

"@

        if ($DisplaySize) {
            $statsContent += @"

Largest File: $largestFileSize $largestFilePath
Largest Folder: $largestFolderSize $($TreeStats.LargestFolder)

"@
        }

        [void]$OutputBuilder.Replace($placeholderText, $statsContent)
    } else {
        if ($null -ne $global:PSStyle -and $null -ne $global:PSStyle.Formatting -and $null -ne $global:PSStyle.Formatting.TableHeader) {
            $headerColor = $global:PSStyle.Formatting.TableHeader
            $resetColor = $global:PSStyle.Reset

            Microsoft.PowerShell.Utility\Write-Information -MessageData ' ' -InformationAction Continue
            Microsoft.PowerShell.Utility\Write-Information -MessageData "$headerColor$headerLine$resetColor" -InformationAction Continue
            Microsoft.PowerShell.Utility\Write-Information -MessageData "$headerColor$underscoreLine$resetColor" -InformationAction Continue
            Microsoft.PowerShell.Utility\Write-Information -MessageData $valuesLine -InformationAction Continue

            if ($DisplaySize) {
                Microsoft.PowerShell.Utility\Write-Information -MessageData ' ' -InformationAction Continue
                Microsoft.PowerShell.Utility\Write-Information -MessageData "$headerColor`Largest File:$resetColor $largestFileSize $largestFilePath" -InformationAction Continue
                Microsoft.PowerShell.Utility\Write-Information -MessageData "$headerColor`Largest Folder:$resetColor $largestFolderSize $($TreeStats.LargestFolder)" -InformationAction Continue
            }
        } else {
            Microsoft.PowerShell.Utility\Write-Information -MessageData ' ' -InformationAction Continue
            Microsoft.PowerShell.Utility\Write-Information -MessageData $headerLine -InformationAction Continue
            Microsoft.PowerShell.Utility\Write-Information -MessageData $underscoreLine -InformationAction Continue
            Microsoft.PowerShell.Utility\Write-Information -MessageData $valuesLine -InformationAction Continue

            if ($DisplaySize) {
                Microsoft.PowerShell.Utility\Write-Information -MessageData ' ' -InformationAction Continue
                # Fallback colors are tricky with Microsoft.PowerShell.Utility\Write-Information, stripping them or using default text.
                # Assuming PSStyle is available since we mandate PS 7.5+
                Microsoft.PowerShell.Utility\Write-Information -MessageData "Largest File: $largestFileSize $largestFilePath" -InformationAction Continue
                Microsoft.PowerShell.Utility\Write-Information -MessageData "Largest Folder: $largestFolderSize $($TreeStats.LargestFolder)" -InformationAction Continue
            }
        }
    }
}

# SIG # Begin signature block
# MIIF6QYJKoZIhvcNAQcCoIIF2jCCBdYCAQExDzANBglghkgBZQMEAgEFADB5Bgor
# BgEEAYI3AgEEoGswaTA0BgorBgEEAYI3AgEeMCYCAwEAAAQQH8w7YFlLCE63JNLG
# KX7zUQIBAAIBAAIBAAIBAAIBADAxMA0GCWCGSAFlAwQCAQUABCBW8VAxCE+h5OvP
# A7aN6/SfJG3D2gpV6edzUH3PhgaSwqCCA0IwggM+MIICJqADAgECAhB7BpXex9vi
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
# hvcNAQkEMSIEIATACRD03tMUAQCpnRXZclpAxD0eT7T4nZRvXSniO51cMA0GCSqG
# SIb3DQEBAQUABIIBAJB4XDOSR1orm3lovWU36RaA6Yb/1iEQA6dBDFLoxPKaCYB6
# 8eZr7BEaOeSTpkgKAxl4vnNfku64NpSpSxQoX0sLFAY98SnTrhp+O5guRJDjenUP
# /2aAyhdG5lstztaFcNdv4UmFKDuDZ4LxvO8CLLwBzQ/6bi+//u9wldCAvdi0VjNg
# rR1vNmKHSnDB3aRolHPuTJyHV6OVziacyo6GbhnA04RwQ7SKrp9kT7/OEXEMTuPn
# CzcE/BsKegwsRJ+WxPwL1r6GOMryUIrNFoEZ2gGWdUswtveea/Is0TQGc2R4sgR8
# mQxguKMElL3Jz+QSZbmzL92dhH38tbg9Mr0ln/8=
# SIG # End signature block
