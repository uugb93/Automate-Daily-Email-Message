# Save-GmailAppPassword.ps1
# Run once. Prompts for your Gmail app password and saves it as an encrypted file,
# so the password never appears in the email script.
# The file is encrypted with Windows DPAPI: only the same Windows user on the same
# computer can read it back.

$keyFile = "$env:USERPROFILE\Documents\gmail-app-password.txt"

$securePassword = Read-Host -Prompt "Enter your Gmail app password" -AsSecureString
$securePassword | ConvertFrom-SecureString | Out-File $keyFile

Write-Host "Saved encrypted app password to $keyFile"
