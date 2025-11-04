# PowerShell script to get current user information and save to a randomly named .ps1 file

# Get current user information
$currentUserInfo = @{
    UserName = $env:USERNAME
    UserDomain = $env:USERDOMAIN
    ComputerName = $env:COMPUTERNAME
    UserSID = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$env:USERNAME' AND Domain='$env:USERDOMAIN'").SID
    UserProfile = $env:USERPROFILE
    Date = Get-Date
}

# Convert the user information to PowerShell hashtable format
$userInfoString = "@{`n"
$userInfoString += "    UserName = '$($currentUserInfo.UserName)`n"
$userInfoString += "    UserDomain = '$($currentUserInfo.UserDomain)`n"
$userInfoString += "    ComputerName = '$($currentUserInfo.ComputerName)`n"
$userInfoString += "    UserSID = '$($currentUserInfo.UserSID)`n"
$userInfoString += "    UserProfile = '$($currentUserInfo.UserProfile)`n"
$userInfoString += "    Date = '$($currentUserInfo.Date)`n"
$userInfoString += "}`n"

# Generate a random filename
$randomFileName = "user_info_" + (Get-Random -Maximum 10000) + ".ps1"

# Save the user information to the randomly named file
$userInfoString | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "Current user information has been saved to: $randomFileName"
Write-Host "User Info:"
Write-Host "  Username: $($currentUserInfo.UserName)"
Write-Host "  Domain: $($currentUserInfo.UserDomain)"
Write-Host "  Computer: $($currentUserInfo.ComputerName)"
Write-Host "  Profile Path: $($currentUserInfo.UserProfile)"