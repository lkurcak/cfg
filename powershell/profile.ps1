# Windows PowerShell's profile, on any Windows of mine. The profile itself
# ($PROFILE, which is in OneDrive when Documents is) holds one line:
#   . "$HOME\repos\cfg\powershell\profile.ps1"

Set-Alias vim nvim
Set-Alias vi nvim
Set-Alias ll Get-ChildItem
function grep { rg @args }

# Use Git for Windows' OpenSSH instead of Windows' built-in one, which can't
# share connections (ControlMaster). scp/sftp too, so they reuse them.
Set-Alias ssh  'C:\Program Files\Git\usr\bin\ssh.exe'
Set-Alias scp  'C:\Program Files\Git\usr\bin\scp.exe'
Set-Alias sftp 'C:\Program Files\Git\usr\bin\sftp.exe'
# Their YubiKey helper (usr\lib\ssh\ssh-sk-helper.exe) needs Git's DLLs from
# usr\bin, found via PATH. Appended, so Windows' own commands still come first.
if (($env:Path -split ';') -notcontains 'C:\Program Files\Git\usr\bin') {
    $env:Path += ';C:\Program Files\Git\usr\bin'
}
