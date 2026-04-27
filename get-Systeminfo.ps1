# ================================
#   Systeminfo für Weiterverkauf
# ================================

Write-Host "======================================" -ForegroundColor Cyan
Write-Host "      SYSTEMINFORMATIONEN (VERKAUF)    " -ForegroundColor Cyan
Write-Host "======================================" -ForegroundColor Cyan

# --- Grunddaten ---
Write-Host "`n--- Grundlegende Systemdaten ---" -ForegroundColor Yellow
Get-ComputerInfo | Select-Object CsManufacturer, CsModel, WindowsProductName, WindowsVersion, OsHardwareAbstractionLayer | Format-List

# --- CPU ---
Write-Host "`n--- Prozessor ---" -ForegroundColor Yellow
Get-CimInstance Win32_Processor | Select-Object Name, NumberOfCores, NumberOfLogicalProcessors, MaxClockSpeed | Format-List

# --- RAM ---
Write-Host "`n--- Arbeitsspeicher ---" -ForegroundColor Yellow
Get-CimInstance Win32_PhysicalMemory | 
    Select-Object Manufacturer, PartNumber, Capacity, Speed |
    Format-Table -AutoSize
$totalRAM = (Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory / 1GB
Write-Host ("Gesamt: {0:N2} GB" -f $totalRAM)

# --- GPU ---
Write-Host "`n--- Grafikkarte(n) ---" -ForegroundColor Yellow
Get-CimInstance Win32_VideoController | 
    Select-Object Name, AdapterRAM, DriverVersion | 
    Format-Table -AutoSize

# --- Laufwerke ---
Write-Host "`n--- Laufwerke (SSD/HDD) ---" -ForegroundColor Yellow
Get-PhysicalDisk | Select-Object FriendlyName, MediaType, Size, SerialNumber | Format-Table -AutoSize

Write-Host "`n--- Partitionen ---" -ForegroundColor Yellow
Get-Volume | Select-Object DriveLetter, FileSystemLabel, FileSystem, SizeRemaining, Size | Format-Table -AutoSize

# --- Mainboard ---
Write-Host "`n--- Mainboard ---" -ForegroundColor Yellow
Get-CimInstance Win32_BaseBoard | Select-Object Manufacturer, Product, SerialNumber | Format-List

# --- BIOS ---
Write-Host "`n--- BIOS ---" -ForegroundColor Yellow
Get-CimInstance Win32_BIOS | Select-Object Manufacturer, SMBIOSBIOSVersion, ReleaseDate | Format-List

# --- Seriennummer ---
Write-Host "`n--- Geräte-Seriennummer ---" -ForegroundColor Yellow
(Get-CimInstance Win32_BIOS).SerialNumber

# --- Akku (nur Laptops) ---
Write-Host "`n--- Akku (falls vorhanden) ---" -ForegroundColor Yellow
Get-CimInstance Win32_Battery | Select-Object Name, EstimatedChargeRemaining, BatteryStatus | Format-List

# --- Netzwerk ---
Write-Host "`n--- Netzwerkadapter ---" -ForegroundColor Yellow
Get-NetAdapter | Select-Object Name, InterfaceDescription, Status, LinkSpeed | Format-Table -AutoSize

Write-Host "`n--- IP-Adressen ---" -ForegroundColor Yellow
Get-NetIPAddress | Select-Object InterfaceAlias, IPAddress, AddressFamily | Format-Table -AutoSize

Write-Host "`n======================================" -ForegroundColor Cyan
Write-Host "   ENDE DER SYSTEMINFORMATIONEN" -ForegroundColor Cyan
Write-Host "======================================" -ForegroundColor Cyan
