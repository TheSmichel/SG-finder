param(
    [Parameter(Mandatory=$true)]
    [string]$StartPath
)

# Prüfen, ob der Ordner existiert
if (-not (Test-Path $StartPath)) {
    Write-Error "Pfad '$StartPath' existiert nicht."
    exit
}

# Alle Ordner rekursiv ablaufen
Get-ChildItem -Path $StartPath -Directory -Recurse -Force | ForEach-Object {
    $folderPath = $_.FullName

    try {
        $acl = Get-Acl -Path $folderPath
        $groups = @()

        foreach ($ace in $acl.Access) {
            try {
                $sidObj = New-Object System.Security.Principal.SecurityIdentifier($ace.IdentityReference.Value)
                $ntAccount = $sidObj.Translate([System.Security.Principal.NTAccount])
                $accountName = $ntAccount.Value

                # Nur Gruppen hinzufügen
                $adObject = Get-ADGroup -Filter { SamAccountName -eq $accountName.Split("\")[-1] } -ErrorAction SilentlyContinue
                if ($adObject) {
                    $groups += $accountName
                }
            } catch {
                # Falls es kein SID ist oder Auflösung fehlschlägt
                $groups += $ace.IdentityReference.Value
            }
        }

        if ($groups.Count -gt 0) {
            [PSCustomObject]@{
                Ordner = $folderPath
                Gruppen = ($groups | Sort-Object -Unique) -join ", "
            }
        }
    } catch {
        Write-Warning "Berechtigungen für '$folderPath' konnten nicht gelesen werden: $_"
    }
}
