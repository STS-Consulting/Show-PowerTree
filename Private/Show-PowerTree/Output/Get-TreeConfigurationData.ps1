function Get-TreeConfigurationData {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [PSCustomObject]$TreeConfiguration
    )

    $configurationLines = @()

    # Sort configuration
    $sortByText = if ([string]::IsNullOrEmpty($TreeConfiguration.SortBy)) { 'Name' } else { $TreeConfiguration.SortBy }
    $direction = if ($TreeConfiguration.SortDescending) { 'Descending' } else { 'Ascending' }
    $configurationLines += 'Sort By'.PadRight(22) + " $sortByText $direction"

    # Display columns
    $displayColumns = @()
    foreach ($column in $TreeConfiguration.HeaderTable.HeaderColumns) {
        if ($column -ne 'Hierarchy') {
            $displayColumns += $column
        }
    }
    $displayText = if ($displayColumns.Count -gt 0) { $displayColumns -join ', ' } else { 'Hierarchy Only' }
    $configurationLines += 'Display Columns'.PadRight(22) + " $displayText"

    # Human readable sizes
    $humanReadableText = if ($TreeConfiguration.HumanReadableSize -ne $true) { 'False' } else { 'True' }
    $configurationLines += 'Human Readable Sizes'.PadRight(22) + " $humanReadableText"

    # Directory only
    $configurationLines += 'Directory Only'.PadRight(22) + " $($TreeConfiguration.DirectoryOnly.ToString())"

    # Show hidden files
    $configurationLines += 'Show Hidden Files'.PadRight(22) + " $($TreeConfiguration.ShowHiddenFiles.ToString())"

    # Prune empty folders
    $configurationLines += 'Prune Empty Folders'.PadRight(22) + " $($TreeConfiguration.PruneEmptyFolders.ToString())"

    # Maximum depth
    $maximumDepthText = if ($TreeConfiguration.MaximumDepth -eq -1) { 'Unlimited' } else { $TreeConfiguration.MaximumDepth.ToString() }
    $configurationLines += 'Maximum Depth'.PadRight(22) + " $maximumDepthText"

    # Excluded directories
    $excludedDirectoriesText = if ($TreeConfiguration.ExcludeDirectories -and $TreeConfiguration.ExcludeDirectories.Count -gt 0) {
        $TreeConfiguration.ExcludeDirectories -join ', '
    } else {
        'None'
    }
    $configurationLines += 'Excluded Directories'.PadRight(22) + " $excludedDirectoriesText"

    # File extension filtering
    $includeExtensions = @()
    $excludeExtensions = @()

    if ($TreeConfiguration.ChildItemFileParameters -and $TreeConfiguration.ChildItemFileParameters.ContainsKey('Include')) {
        $includeExtensions = $TreeConfiguration.ChildItemFileParameters['Include']
    }

    if ($TreeConfiguration.ChildItemFileParameters -and $TreeConfiguration.ChildItemFileParameters.ContainsKey('Exclude')) {
        $excludeExtensions = $TreeConfiguration.ChildItemFileParameters['Exclude']
    }

    $includeText = if ($includeExtensions.Count -gt 0) { $includeExtensions -join ', ' } else { 'None' }
    $excludeText = if ($excludeExtensions.Count -gt 0) { $excludeExtensions -join ', ' } else { 'None' }

    $configurationLines += 'Include File Types'.PadRight(22) + " $includeText"
    $configurationLines += 'Exclude File Types'.PadRight(22) + " $excludeText"

    # File size bounds
    if ($TreeConfiguration.FileSizeBounds) {
        $lowerBound = $TreeConfiguration.FileSizeBounds.LowerBound
        $upperBound = $TreeConfiguration.FileSizeBounds.UpperBound
        $humanReadableLowerBound = if ($lowerBound -ge 0) { Get-HumanReadableSize -Bytes $lowerBound -Format 'Compact' } else { $null }
        $humanReadableUpperBound = if ($upperBound -ge 0) { Get-HumanReadableSize -Bytes $upperBound -Format 'Compact' } else { $null }

        $sizeFilterText = switch ($true) {
            (($lowerBound -ge 0) -and ($upperBound -ge 0)) {
                "Between $humanReadableLowerBound and $humanReadableUpperBound"
            }
            (($lowerBound -ge 0) -and ($upperBound -lt 0)) {
                "Minimum $humanReadableLowerBound"
            }
            (($lowerBound -lt 0) -and ($upperBound -ge 0)) {
                "Maximum $humanReadableUpperBound"
            }
            default { 'None' }
        }

        $configurationLines += 'File Size Filter'.PadRight(22) + " $sizeFilterText"
    } else {
        $configurationLines += 'File Size Filter'.PadRight(22) + ' None'
    }

    $configurationLines += ''

    return $configurationLines
}

# SIG # Begin signature block
# MIIF6QYJKoZIhvcNAQcCoIIF2jCCBdYCAQExDzANBglghkgBZQMEAgEFADB5Bgor
# BgEEAYI3AgEEoGswaTA0BgorBgEEAYI3AgEeMCYCAwEAAAQQH8w7YFlLCE63JNLG
# KX7zUQIBAAIBAAIBAAIBAAIBADAxMA0GCWCGSAFlAwQCAQUABCASAcXfDWD7GQ+B
# +3LiNjYpy/1w7N2ekXOTjymGRssBlKCCA0IwggM+MIICJqADAgECAhB7BpXex9vi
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
# hvcNAQkEMSIEIHBPuWL4PRTIyoY0do5ATz97qmFItrN7MSdA8mOfBaWsMA0GCSqG
# SIb3DQEBAQUABIIBAFEzNu767Che9pSiKZHgnmFwgOikALRXOrQvr2uGN4TxwQJX
# SEfIem/+Gsi+9o/s24Yo0G2MmHMlZVYFyeOUI95Jl0q1AAbsdxTiPfVijrSCTkqm
# elmmSljkXdO2SOiY4W1pB3fB8VamiCLjcVniQaNZfH26p86WgEDItW+Lo5KqkD2K
# 4bxM2ZhSWskc8N+aGA5yJLCmUV+69DzGyGl6GhPOsRZTyr/CPg5S7y8dhb6Tr4Db
# clfrXKfbR7ztDHeCanzCxs/N1A85p3VkqXF6Bh1+igfWBOsK3aalx88a5z/AbFvr
# sAI1w+d6t7k/5/cfFd994AS49gWkqLjRaF2ygKo=
# SIG # End signature block
