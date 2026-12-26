
function Build-OutputLine {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [hashtable]$HeaderTable,

        [Parameter(Mandatory = $true)]
        [System.IO.FileSystemInfo]$Item,

        [Parameter(Mandatory = $true)]
        [string]$TreePrefix,

        [Parameter(Mandatory = $true)]
        [bool]$HumanReadableSizes
    )

    $directorySize = 0
    $namePosition = -1
    $nameLength = 0

    $outputLine = ' ' * $HeaderTable.HeaderLine.Length

    # Process each column and place content at the correct position
    foreach ($column in $HeaderTable.HeaderColumns) {
        if ($column -eq 'Hierarchy') {
            # Handle hierarchy column separately (it contains the tree structure and filename)
            $hierarchyPosition = $HeaderTable.Indentations[$column]
            $content = "$TreePrefix$($Item.Name)"

            $namePosition = $hierarchyPosition + $TreePrefix.Length
            $nameLength = $Item.Name.Length

            # Replace characters at the hierarchy position with the content
            if ($hierarchyPosition -lt $outputLine.Length) {
                $outputLine = $outputLine.Remove($hierarchyPosition)
            } else {
                $outputLine = $outputLine.PadRight($hierarchyPosition)
            }
            $outputLine = $outputLine + $content
        } else {
            $columnPosition = $HeaderTable.Indentations[$column]
            $content = ''


            switch ($column) {
                'Mode' {
                    $content = $Item.Mode.ToString()
                }
                'Creation Date' {
                    $content = $Item.CreationTime.ToString('yyyy-MM-dd HH:mm')
                }
                'Modification Date' {
                    $content = $Item.LastWriteTime.ToString('yyyy-MM-dd HH:mm')
                }
                'Last Access Date' {
                    $content = $Item.LastAccessTime.ToString('yyyy-MM-dd HH:mm')
                }
                # for folders get the the size of all folders recursively
                # for files get the size of the file
                'Size' {
                    if ($Item -is [System.IO.FileInfo]) {
                        if ($HumanReadableSizes) {
                            $content = Get-HumanReadableSize -Bytes $Item.Length -Format 'Padded'
                        } else {
                            $content = $Item.Length
                        }
                        # Set to zero for files
                        $directorySize = 0
                    } else {
                        # Calculate directory size
                        $directorySize = (Get-ChildItem -LiteralPath $Item.FullName -Recurse -File -ErrorAction SilentlyContinue |
                                Measure-Object -Property Length -Sum).Sum
                        if ($HumanReadableSizes) {
                            $content = Get-HumanReadableSize -Bytes $directorySize -Format 'Padded'
                        } else {
                            $content = $directorySize
                        }
                    }
                }
            }

            # Replace characters at the column position with the content
            if ($columnPosition -lt $outputLine.Length) {
                # Calculate how many characters we can safely replace
                $replaceLength = [Math]::Min($content.Length, [Math]::Max(0, $outputLine.Length - $columnPosition))

                if ($replaceLength -gt 0) {
                    $outputLine = $outputLine.Remove($columnPosition, $replaceLength)
                }

                # Make sure we have enough space before using Substring
                if ($columnPosition -lt $outputLine.Length) {
                    $remainingLength = [Math]::Max(0, $outputLine.Length - ($columnPosition + $content.Length))
                    if ($remainingLength -gt 0) {
                        $outputLine = $outputLine.Substring(0, $columnPosition) + $content + $outputLine.Substring($columnPosition + $content.Length)
                    } else {
                        $outputLine = $outputLine.Substring(0, $columnPosition) + $content
                    }
                } else {
                    $outputLine = $outputLine.PadRight($columnPosition) + $content
                }
            } else {
                $outputLine = $outputLine.PadRight($columnPosition) + $content
            }
        }
    }

    return @{
        Line          = $outputLine
        SizeColorInfo = if (($Item -is [System.IO.FileInfo]) -and ($HeaderTable.HeaderColumns -contains 'Size')) {
            Get-SizeColor -Bytes $Item.Length
        } else {
            $null
        }
        SizePosition  = if ($HeaderTable.HeaderColumns -contains 'Size') {
            $HeaderTable.Indentations['Size']
        } else {
            -1
        }
        SizeLength    = if (($Item -is [System.IO.FileInfo]) -and ($HeaderTable.HeaderColumns -contains 'Size')) {
            (Get-HumanReadableSize -Bytes $Item.Length -Format 'Padded').Length
        } else {
            0
        }
        DirectorySize = if ($Item -isnot [System.IO.FileInfo]) {
            $directorySize
        } else {
            0
        }
        NamePosition  = $namePosition
        NameLength    = $nameLength
    }
}

# SIG # Begin signature block
# MIIF6QYJKoZIhvcNAQcCoIIF2jCCBdYCAQExDzANBglghkgBZQMEAgEFADB5Bgor
# BgEEAYI3AgEEoGswaTA0BgorBgEEAYI3AgEeMCYCAwEAAAQQH8w7YFlLCE63JNLG
# KX7zUQIBAAIBAAIBAAIBAAIBADAxMA0GCWCGSAFlAwQCAQUABCBktLZTwrAS08Vg
# Wp58OThgncg5kNaTpp8s5HzcDLwJ3qCCA0IwggM+MIICJqADAgECAhB7BpXex9vi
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
# hvcNAQkEMSIEIJ5RRgsWF1YDL2yp5jpH1EFsRUQXkSQjtw/CHl6bEhr6MA0GCSqG
# SIb3DQEBAQUABIIBAI3ji31FD57RYVKg4ays6IIGBPyZCUZzStRIHYvKth0vctfd
# blTCxDKinjV27Ukgc2ozo5ErGUR08Y/6m0JLhjGSAsLHz+HgdQkWk9xsjvTPBiS9
# DdAfg2XJeK6mI3rkNxkqSE6FbqnWUb7D/7HXpYhMKyIhtKMkloz0uAgpc13l7QWn
# s1QYeL0bybSrESCgBiWABa2wScpmB+fEbbS0cd3g4/UQfPuuMpBsdAaD871Eq4R2
# VmHAkDDuiK+viC23+ywhsOcwIul/AbH9oWbl0GhOEke0PFoZCZqxlDBL2SBj8A2r
# 1bZ2fNEbtQh3HQs53tyocUAPu37k0t9PRa5QfhA=
# SIG # End signature block
