function Edit-PowerTreeConfiguration {
    <#
    .SYNOPSIS
        Opens the PowerTree configuration file in the default editor.

    .DESCRIPTION
        The Edit-PowerTreeConfiguration cmdlet (alias 'Edit-PowerTree', 'Edit-Ptree') finds or creates the
        'PowerTree.config.json' configuration file for PowerTree and opens it. If the file does not exist, it creates a default one.

    .EXAMPLE
        Edit-PowerTreeConfiguration
        Opens the local or user-profile configuration file (PowerTree.config.json).
    #>
    [CmdletBinding()]
    param()

    if ($IsWindows -or $null -eq $IsWindows) {
        $configurationDirectory = Join-Path -Path $env:USERPROFILE -ChildPath '.PowerTree'
    } else {
        $configurationDirectory = Join-Path -Path $env:HOME -ChildPath '.PowerTree'
    }

    $preferredPath = Join-Path -Path $configurationDirectory -ChildPath 'PowerTree.config.json'
    $legacyPath = Join-Path -Path $configurationDirectory -ChildPath 'config.json'

    # Check for legacy migration: if PowerTree.config.json doesn't exist, but legacy config.json exists
    if (-not (Test-Path -Path $preferredPath) -and (Test-Path -Path $legacyPath)) {
        try {
            Copy-Item -Path $legacyPath -Destination $preferredPath -Force
            Microsoft.PowerShell.Utility\Write-Information -MessageData "$($PSStyle.Foreground.Cyan)Migrated legacy configuration from $legacyPath to: $preferredPath$($PSStyle.Reset)" -InformationAction Continue
        } catch {
            Write-Warning "Failed to migrate legacy configuration file: $PSItem"
        }
    }

    $configurationPaths = Get-ConfigurationPaths
    $existingConfiguration = $configurationPaths | Where-Object { Test-Path $PSItem } | Select-Object -First 1

    if ($existingConfiguration) {
        $configurationPath = $existingConfiguration
    } else {
        if (-not (Test-Path -Path $configurationDirectory)) {
            New-Item -Path $configurationDirectory -ItemType Directory -Force | Out-Null
            Microsoft.PowerShell.Utility\Write-Information -MessageData "$($PSStyle.Foreground.Cyan)Created directory: $configurationDirectory$($PSStyle.Reset)" -InformationAction Continue
        }

        $configurationPath = $preferredPath
    }

    $configurationExists = Test-Path -Path $configurationPath

    if (-not $configurationExists) {
        try {
            $configurationDirectory = Split-Path -Parent $configurationPath
            if (-not (Test-Path -Path $configurationDirectory)) {
                New-Item -Path $configurationDirectory -ItemType Directory -Force | Out-Null
                Microsoft.PowerShell.Utility\Write-Information -MessageData "$($PSStyle.Foreground.Cyan)Created directory: $configurationDirectory$($PSStyle.Reset)" -InformationAction Continue
            }

            $defaultConfiguration = Get-DefaultConfiguration
            $defaultConfiguration | ConvertTo-Json -Depth 4 | Out-File -FilePath $configurationPath -Encoding utf8

            Microsoft.PowerShell.Utility\Write-Information -MessageData "$($PSStyle.Foreground.Green)Created new configuration file at: $configurationPath$($PSStyle.Reset)" -InformationAction Continue
        } catch {
            Write-Error "Failed to create configuration file: $PSItem" -ErrorAction Stop
        }
    } else {
        Microsoft.PowerShell.Utility\Write-Information -MessageData "$($PSStyle.Foreground.Cyan)Using existing configuration file: $configurationPath$($PSStyle.Reset)" -InformationAction Continue
    }

    try {
        $resolvedPath = Resolve-Path $configurationPath -ErrorAction Stop

        if ($IsWindows -or $null -eq $IsWindows) {
            Start-Process -FilePath $resolvedPath
        } elseif ($IsMacOS) {
            Start-Process 'open' -ArgumentList $resolvedPath
        } elseif ($IsLinux) {
            $editors = @('xdg-open', 'nano', 'vim', 'vi')
            $editorOpened = $false

            foreach ($editor in $editors) {
                try {
                    Start-Process -FilePath $editor -ArgumentList $resolvedPath -ErrorAction Stop
                    $editorOpened = $true
                    break
                } catch {
                    continue
                }
            }

            if (-not $editorOpened) {
                Write-Warning "Could not open editor. Please manually edit: $resolvedPath"
            }
        }
    } catch {
        Write-Warning "Could not open file: $PSItem"
    }
}

# SIG # Begin signature block
# MIIF6QYJKoZIhvcNAQcCoIIF2jCCBdYCAQExDzANBglghkgBZQMEAgEFADB5Bgor
# BgEEAYI3AgEEoGswaTA0BgorBgEEAYI3AgEeMCYCAwEAAAQQH8w7YFlLCE63JNLG
# KX7zUQIBAAIBAAIBAAIBAAIBADAxMA0GCWCGSAFlAwQCAQUABCAHg+RlRorjPLzL
# rCmDmZTBZiDMXtJdchcErQ4S5s2O4aCCA0IwggM+MIICJqADAgECAhB7BpXex9vi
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
# hvcNAQkEMSIEIIXBVqiiFf1+MAO0xak4TaHQLWq+OO1aV/3ciI5r0ixBMA0GCSqG
# SIb3DQEBAQUABIIBAEvGawqK/aFnfZrwR69eBAtrOcoPgs3fDBA2wQibaOUGDKLF
# u9TdjV+uYgteowYs3G5wbWDhXn1UvxTT5YB57WleR2p830b79Tu0sWdvA4M/nxtz
# mJ+qj2LcPqz5CahYh19Sme/n9NlHo19hZak6XJihA8lOQOadp2XOieNKoCXAqIgd
# iyKog/UJW28IsVW2v2aGLEkCBlBVUEGi1wtDP+sTiZzWNDTFj2JCAYNnXs8ByPBT
# NaIOzqEoba3P3+TvBynjwl6N9ZWPJiH1ZOsghxx6sFYrSCTvwymsewDOdEqsF4Jf
# oqDXqrGL3L4Dp5upzVkGSbwIhM6sAjB8n/6fJPU=
# SIG # End signature block
