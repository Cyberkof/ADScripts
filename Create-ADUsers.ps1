# ============================================
# McAdams-Style AD Bulk User Creation Script
# Run this in PowerShell as Administrator on DC-1
# ============================================

# Import Active Directory Module
Import-Module ActiveDirectory

# Set default password for all users
$Password = ConvertTo-SecureString "McAdams2024!" -AsPlainText -Force

# --- Create OUs (skip if they already exist) ---
$OUs = @(
    "Executive Leadership",
    "Civil Engineering",
    "Planning and Design",
    "Water Resources",
    "Transportation",
    "Geomatics",
    "Construction Administration",
    "Energy",
    "Landscape Architecture",
    "Marketing",
    "Human Resources",
    "Finance",
    "Legal",
    "IT",
    "Social Media"
)

foreach ($OU in $OUs) {
    try {
        New-ADOrganizationalUnit -Name $OU -ProtectedFromAccidentalDeletion $false -ErrorAction Stop
        Write-Host "Created OU: $OU" -ForegroundColor Green
    } catch {
        Write-Host "OU already exists: $OU" -ForegroundColor Yellow
    }
}

# --- Define Users by Department ---
$Users = @(

    # === EXECUTIVE LEADERSHIP ===
    @{First="Karen"; Last="Bishop"; Username="kbishop"; Title="Executive Assistant"; OU="Executive Leadership"}

    # === CIVIL ENGINEERING ===
    @{First="Rachel"; Last="Foster"; Username="rfoster"; Title="Senior Project Manager"; OU="Civil Engineering"}
    @{First="Alan"; Last="Graves"; Username="agraves"; Title="Senior Project Manager"; OU="Civil Engineering"}
    @{First="Whitney"; Last="Cole"; Username="wcole"; Title="Project Manager"; OU="Civil Engineering"}
    @{First="Derrick"; Last="Lowe"; Username="dlowe"; Title="Project Manager"; OU="Civil Engineering"}
    @{First="Tara"; Last="Blevins"; Username="tblevins"; Title="Project Engineer"; OU="Civil Engineering"}

    # === PLANNING AND DESIGN ===
    @{First="Christine"; Last="Avery"; Username="cavery"; Title="Senior Planner"; OU="Planning and Design"}
    @{First="Rodney"; Last="Hurst"; Username="rhurst"; Title="Senior Planner"; OU="Planning and Design"}
    @{First="Tiffany"; Last="Dunn"; Username="tdunn"; Title="Planner"; OU="Planning and Design"}
    @{First="Wesley"; Last="Sharp"; Username="wsharp"; Title="Planner"; OU="Planning and Design"}
    @{First="Amber"; Last="Cortez"; Username="acortez"; Title="Design Associate"; OU="Planning and Design"}

    # === WATER RESOURCES ===
    @{First="Natalie"; Last="Franco"; Username="nfranco"; Title="Senior Project Manager"; OU="Water Resources"}
    @{First="Preston"; Last="Clay"; Username="pclay"; Title="Project Engineer"; OU="Water Resources"}
    @{First="Simone"; Last="Tucker"; Username="stucker"; Title="Staff Engineer"; OU="Water Resources"}
    @{First="Jake"; Last="Ellison"; Username="jellison"; Title="Field Technician"; OU="Water Resources"}
    @{First="Carmen"; Last="Rios"; Username="crios"; Title="Water Quality Analyst"; OU="Water Resources"}

    # === TRANSPORTATION ===
    @{First="Lonnie"; Last="Barker"; Username="lbarker"; Title="Senior Project Manager"; OU="Transportation"}
    @{First="Dana"; Last="Wilkins"; Username="dwilkins"; Title="Project Manager"; OU="Transportation"}
    @{First="Ruben"; Last="Acosta"; Username="racosta"; Title="Traffic Engineer"; OU="Transportation"}
    @{First="Kayla"; Last="Sims"; Username="ksims"; Title="Transportation Planner"; OU="Transportation"}
    @{First="Marcus"; Last="Tate"; Username="mtate"; Title="GIS Technician"; OU="Transportation"}

    # === GEOMATICS ===
    @{First="Todd"; Last="Ramsey"; Username="tramsey"; Title="Senior Survey Manager"; OU="Geomatics"}
    @{First="Valerie"; Last="Hinton"; Username="vhinton"; Title="Survey Project Manager"; OU="Geomatics"}
    @{First="Brent"; Last="Shafer"; Username="bshafer"; Title="Survey Crew Chief"; OU="Geomatics"}
    @{First="Dominic"; Last="Luna"; Username="dluna"; Title="Survey Crew Chief"; OU="Geomatics"}
    @{First="Paige"; Last="Owens"; Username="powens"; Title="GIS Analyst"; OU="Geomatics"}

    # === CONSTRUCTION ADMINISTRATION ===
    @{First="Keith"; Last="Middleton"; Username="kmiddleton"; Title="Senior Construction Manager"; OU="Construction Administration"}
    @{First="April"; Last="Cobb"; Username="acobb"; Title="Construction Inspector"; OU="Construction Administration"}
    @{First="Shane"; Last="Gallagher"; Username="sgallagher"; Title="Construction Inspector"; OU="Construction Administration"}
    @{First="Lydia"; Last="Brennan"; Username="lbrennan"; Title="Project Coordinator"; OU="Construction Administration"}
    @{First="Gordon"; Last="Wise"; Username="gwise"; Title="Field Inspector"; OU="Construction Administration"}

    # === ENERGY ===
    @{First="Max"; Last="Thornton"; Username="mthornton"; Title="Senior Project Manager"; OU="Energy"}
    @{First="Erica"; Last="Dawson"; Username="edawson"; Title="Project Engineer"; OU="Energy"}
    @{First="Caleb"; Last="Hensley"; Username="chensley"; Title="Staff Engineer"; OU="Energy"}
    @{First="Nora"; Last="Pitts"; Username="npitts"; Title="Energy Analyst"; OU="Energy"}
    @{First="Ivan"; Last="Rocha"; Username="irocha"; Title="Project Coordinator"; OU="Energy"}

    # === LANDSCAPE ARCHITECTURE ===
    @{First="Rita"; Last="Santiago"; Username="rsantiago"; Title="Senior Landscape Architect"; OU="Landscape Architecture"}
    @{First="Owen"; Last="Bradshaw"; Username="obradshaw"; Title="Landscape Designer"; OU="Landscape Architecture"}
    @{First="Kira"; Last="Novak"; Username="knovak"; Title="Landscape Designer"; OU="Landscape Architecture"}
    @{First="Terrence"; Last="Hodge"; Username="thodge"; Title="Irrigation Specialist"; OU="Landscape Architecture"}
    @{First="Stella"; Last="Park"; Username="spark"; Title="Design Intern"; OU="Landscape Architecture"}

    # === MARKETING ===
    @{First="Lindsey"; Last="Crane"; Username="lcrane"; Title="Marketing Coordinator"; OU="Marketing"}
    @{First="Felix"; Last="Duran"; Username="fduran"; Title="Graphic Designer"; OU="Marketing"}
    @{First="Alicia"; Last="Maynard"; Username="amaynard"; Title="Proposal Writer"; OU="Marketing"}
    @{First="Devon"; Last="Hartley"; Username="dhartley"; Title="Social Media Specialist"; OU="Marketing"}
    @{First="Gina"; Last="Roth"; Username="groth"; Title="Content Strategist"; OU="Marketing"}

    # === HUMAN RESOURCES ===
    @{First="Renee"; Last="Osborne"; Username="rosborne"; Title="HR Generalist"; OU="Human Resources"}
    @{First="Malik"; Last="Jefferson"; Username="mjefferson"; Title="HR Coordinator"; OU="Human Resources"}
    @{First="Courtney"; Last="Briggs"; Username="cbriggs"; Title="Benefits Administrator"; OU="Human Resources"}
    @{First="Lucia"; Last="Navarro"; Username="lnavarro"; Title="Training Specialist"; OU="Human Resources"}
    @{First="Terrell"; Last="Hammond"; Username="thammond"; Title="Recruiter"; OU="Human Resources"}

    # === FINANCE ===
    @{First="Daryl"; Last="Hubbard"; Username="dhubbard"; Title="Controller"; OU="Finance"}
    @{First="Janet"; Last="Mosley"; Username="jmosley"; Title="Senior Accountant"; OU="Finance"}
    @{First="Ray"; Last="Figueroa"; Username="rfigueroa"; Title="Staff Accountant"; OU="Finance"}
    @{First="Tamara"; Last="Beck"; Username="tbeck"; Title="Accounts Payable Specialist"; OU="Finance"}
    @{First="Leo"; Last="Sparks"; Username="lsparks"; Title="Payroll Specialist"; OU="Finance"}

    # === LEGAL ===
    @{First="Nina"; Last="Castellano"; Username="ncastellano"; Title="Paralegal"; OU="Legal"}
    @{First="Ross"; Last="Whitfield"; Username="rwhitfield"; Title="Contracts Administrator"; OU="Legal"}
    @{First="Debra"; Last="Ingram"; Username="dingram"; Title="Compliance Analyst"; OU="Legal"}
    @{First="Vincent"; Last="Cooke"; Username="vcooke"; Title="Legal Assistant"; OU="Legal"}
    @{First="Haley"; Last="Monroe"; Username="hmonroe"; Title="Risk Manager"; OU="Legal"}

    # === IT ===
    @{First="Kelsey"; Last="Tran"; Username="ktran"; Title="IT Support Specialist"; OU="IT"}

    # === SOCIAL MEDIA ===
    @{First="Zara"; Last="Mitchell"; Username="zmitchell"; Title="Social Media Manager"; OU="Social Media"}
    @{First="Diego"; Last="Fuentes"; Username="dfuentes"; Title="Content Creator"; OU="Social Media"}
    @{First="Priya"; Last="Sharma"; Username="psharma"; Title="Community Manager"; OU="Social Media"}
    @{First="Liam"; Last="O'Brien"; Username="lobrien"; Title="Video Producer"; OU="Social Media"}
    @{First="Aisha"; Last="Coleman"; Username="acoleman"; Title="Analytics Specialist"; OU="Social Media"}
)

# --- Create Users ---
$DomainDN = (Get-ADDomain).DistinguishedName
$Created = 0
$Skipped = 0

foreach ($User in $Users) {
    $OUDN = "OU=$($User.OU),$DomainDN"
    $DisplayName = "$($User.First) $($User.Last)"
    
    try {
        New-ADUser `
            -Name $DisplayName `
            -GivenName $User.First `
            -Surname $User.Last `
            -SamAccountName $User.Username `
            -UserPrincipalName "$($User.Username)@vigilimaging.local" `
            -Title $User.Title `
            -Department $User.OU `
            -Path $OUDN `
            -AccountPassword $Password `
            -Enabled $true `
            -PasswordNeverExpires $true `
            -ChangePasswordAtLogon $false `
            -ErrorAction Stop

        Write-Host "Created user: $DisplayName ($($User.Username)) in $($User.OU)" -ForegroundColor Green
        $Created++
    } catch {
        Write-Host "Skipped (already exists or error): $DisplayName - $($_.Exception.Message)" -ForegroundColor Yellow
        $Skipped++
    }
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "COMPLETE: $Created users created, $Skipped skipped" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
