# Daily Email Automation (PowerShell + Task Scheduler)

A small Windows automation project: a PowerShell script that sends a daily report email through Gmail, run on a schedule by Task Scheduler. The Gmail app password is stored as an encrypted file, so it never appears in the script itself.

## What it does

1. `Save-GmailAppPassword.ps1` asks for a Gmail app password once and saves it as an encrypted file.
2. `Send-DailyReport.ps1` reads that file, signs in to Gmail's SMTP server (port 587, TLS) and sends the report email.
3. Task Scheduler runs `Send-DailyReport.ps1` every day.

## Tools used

- PowerShell (Windows PowerShell 5.1)
- Windows 10, Task Scheduler
- Gmail SMTP with a Google app password (requires 2-Step Verification on the Google account)

## How to run it

1. Turn on 2-Step Verification for the Google account, then create an app password in Google Account > Security.
2. Run `Save-GmailAppPassword.ps1` and paste the app password when asked.
3. Edit the addresses at the top of `Send-DailyReport.ps1`, then run it once to test.
4. In Task Scheduler, create a basic task with a daily trigger and this action:
   - Program: `powershell.exe`
   - Arguments: `-ExecutionPolicy Bypass -File "C:\path\to\Send-DailyReport.ps1"`

## Walkthrough screenshots

Creating the Google app password (the password itself is blacked out):
<p align="center"><img src="https://imgur.com/Frqzn01.png" width="80%" alt="Google Account security page after creating an app password"/></p>

Saving the app password as an encrypted file:
<p align="center"><img src="https://imgur.com/Mfrj0ni.png" width="80%" alt="PowerShell code that saves the app password as an encrypted string"/></p>

The email script:
<p align="center"><img src="https://imgur.com/Q7ePLDV.png" width="80%" alt="Daily report email script in Notepad"/></p>

Running the script in PowerShell ISE:
<p align="center"><img src="https://imgur.com/UkSVZ6y.png" width="80%" alt="Running the email script in PowerShell ISE"/></p>

The report arriving in Gmail:
<p align="center"><img src="https://imgur.com/GP8Kynw.png" width="80%" alt="Daily Report email received in the Gmail inbox"/></p>

## What I learned

- Why an app password (not the account password) is used for SMTP sign-in
- Keeping secrets out of scripts with `ConvertFrom-SecureString` / `ConvertTo-SecureString`
- Running PowerShell scripts on a schedule with Task Scheduler

## Notes

- The screenshots show my first version, which encrypted the password with a fixed key. The scripts in this repo use Windows DPAPI instead (no key in the script), so only the same Windows user on the same computer can decrypt the file.
- `Send-MailMessage` still works in Windows PowerShell but Microsoft marks it obsolete. A next step would be rewriting it with a supported mail library.
