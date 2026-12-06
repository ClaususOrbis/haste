# Haste

Copy a command and run in PowerShell.

### Single-use
```
irm https://claususorbis.github.io/haste/amdi.ps1 | iex
```

### Background service

#### Enable
```bash
& ([scriptblock]::Create((irm https://claususorbis.github.io/haste/amdi.ps1))) "enable"
```

#### Disable
```bash
& ([scriptblock]::Create((irm https://claususorbis.github.io/haste/amdi.ps1))) "disable"
```