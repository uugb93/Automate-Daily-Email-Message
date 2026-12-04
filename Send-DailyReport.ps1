# Send-DailyReport.ps1
# Sends a daily report email through Gmail's SMTP server.
# Run Save-GmailAppPassword.ps1 once first, then schedule this script in Task Scheduler.

# Gmail settings (replace the example addresses with your own)
$smtpServer     = "smtp.gmail.com"
$smtpFrom       = "your.address@gmail.com"
$smtpTo         = "your.address@gmail.com"
$messageSubject = "Daily Report"
$messageBody    = "This is your daily report."

# Read the stored app password
$keyFile        = "$env:USERPROFILE\Documents\gmail-app-password.txt"
$securePassword = Get-Content $keyFile | ConvertTo-SecureString

# Build the credential from the address and the stored password
$credential = New-Object -TypeName System.Management.Automation.PSCredential -ArgumentList $smtpFrom, $securePassword

# Send the email over TLS on port 587
$mailParams = @{
    SmtpServer = $smtpServer
    Port       = 587
    UseSsl     = $true
    Credential = $credential
    From       = $smtpFrom
    To         = $smtpTo
    Subject    = $messageSubject
    Body       = $messageBody
}
Send-MailMessage @mailParams
