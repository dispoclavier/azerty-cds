<#
.SYNOPSIS
    XML-safe cleanup of trailing LibreOffice Calc column styles (C7+) that inflate XHTML exports;
    preserves PreserveWhitespace so inline <text:span> font sizes remain intact.
    Strips stray trailing column/cell styles beyond column 6 from an .ods file without altering
    C1:C6 alignment, formulas, whitespace, or inline <text:span> font formatting.
.NOTES
    Source: Google AI conversation (2026-11-29)
            Whitespace-preserving XML column trim for LibreOffice Calc.
    Usage:
        .\fix-ods-columns.ps1                  # Defaults to .\azerty-cds.ods (6 columns)
        .\fix-ods-columns.ps1 .\other.ods 6    # Targets any specified .ods file and column count
    Prerequisite: Close LibreOffice Calc before running so the .ods file is not locked.
#>

param(
    [string]$File = ".\azerty-cds.ods",
    [int]$KeepColumns = 6
)

Add-Type -AssemblyName System.IO.Compression.FileSystem
$path = (Resolve-Path $File).Path
Copy-Item $path "$path.bak" -Force

$zip = [System.IO.Compression.ZipFile]::Open($path, 'Update')
$entry = $zip.GetEntry('content.xml')
$sr = New-Object System.IO.StreamReader($entry.Open(), [Text.Encoding]::UTF8)
$doc = New-Object System.Xml.XmlDocument
$doc.PreserveWhitespace = $true
$doc.LoadXml($sr.ReadToEnd())
$sr.Close()

$ns = New-Object System.Xml.XmlNamespaceManager($doc.NameTable)
$ns.AddNamespace('table', 'urn:oasis:names:tc:opendocument:xmlns:table:1.0')

foreach ($table in $doc.SelectNodes('//table:table', $ns)) {
    # 1. Reset default-cell-style-name ONLY on <table:table-column> elements past $KeepColumns
    $colIndex = 0
    foreach ($col in $table.SelectNodes('table:table-column', $ns)) {
        $repAttr = $col.GetAttribute('number-columns-repeated', $ns.LookupNamespace('table'))
        $rep = if ($repAttr) { [int]$repAttr } else { 1 }
        if ($colIndex -ge $KeepColumns) {
            if ($col.HasAttribute('default-cell-style-name', $ns.LookupNamespace('table'))) {
                $col.SetAttribute('default-cell-style-name', $ns.LookupNamespace('table'), 'Default')
            }
        }
        $colIndex += $rep
    }

    # 2. Remove trailing empty <table:table-cell> nodes beyond $KeepColumns on every row
    foreach ($row in $table.SelectNodes('table:table-row', $ns)) {
        $cellIndex = 0
        foreach ($cell in @($row.SelectNodes('table:table-cell | table:covered-table-cell', $ns))) {
            $repAttr = $cell.GetAttribute('number-columns-repeated', $ns.LookupNamespace('table'))
            $rep = if ($repAttr) { [int]$repAttr } else { 1 }
            if ($cellIndex -ge $KeepColumns -and -not $cell.HasChildNodes) {
                [void]$row.RemoveChild($cell)
            }
            $cellIndex += $rep
        }
    }
}

$sw = New-Object System.IO.StreamWriter($entry.Open(), (New-Object Text.UTF8Encoding($false)))
$sw.BaseStream.SetLength(0)
$doc.Save($sw)
$sw.Close()
$zip.Dispose()

Write-Host "Done! Columns C1:C$KeepColumns and inline spans preserved untouched. Backup: $path.bak" -ForegroundColor Green
