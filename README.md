# Newton & Gemini Ultimate OS Repair & Optimization Tool

## Overview
This Windows batch script is a comprehensive system repair and optimization tool developed by Newton . It performs critical system checks, repairs, and performance optimizations to ensure your Windows operating system runs smoothly and efficiently.

## Key Features
1. **System File Checker (SFC)**
   - Scans and repairs corrupted system files using `sfc /scannow`

2. **Windows Image Repair**
   - Repairs the Windows image with `DISM /Online /Cleanup-Image /RestoreHealth`
   - Cleans the component store with `DISM /Online /Cleanup-Image /StartComponentCleanup`

3. **Disk Maintenance**
   - Schedules disk check on next reboot with `chkdsk C: /f`
   - Optimizes disk drive with `defrag C: /O` (TRIM for SSDs/defrag for HDDs)

4. **Network Optimization**
   - Resets winsock and TCP/IP stack
   - Flushes DNS cache and renews IP addresses

5. **System Cleanup**
   - Removes temporary files from:
     - System drive (`%systemdrive%`)
     - Windows temp directory (`%windir%\temp`)
     - User temp directory (`%temp%`)
     - Prefetch folder (`%windir%\Prefetch`)
   - Clears Recycle Bin

6. **Privacy & Performance Tweaks**
   - Disables Windows telemetry and delivery optimization services
   - Sets registry keys to prevent data collection

7. **System Reporting**
   - Generates detailed system report saved to Desktop as `System_Report.txt`

8. **Boot Repair**
   - Fixes MBR, boot sector, and rebuilds BCD with `bootrec` commands

## Usage Instructions
1. **Run as Administrator**
   - Right-click the script and select "Run as Administrator"
   - If not run as admin, the script will display an error and exit

2. **Execution Flow**
   - The script will:
     1. Display a welcome message
     2. Perform 12 sequential system checks and repairs
     3. Display progress with status updates
     4. Save system report to Desktop
     5. Display completion message

3. **Post-Execution**
   - Restart your computer to apply all changes
   - Review the `System_Report.txt` file on your Desktop for detailed system information

## Important Notes
- **Administrative Privileges Required**: The script must be run with administrator rights to perform system-level changes
- **Backup Recommendation**: While the script is safe, it's recommended to backup important data before running system repair tools
- **Reboot Required**: All changes will take effect after restarting your computer
- **Execution Time**: The script may take 15-30 minutes to complete depending on system conditions

## Safety
- The script uses standard Windows maintenance commands (SFC, DISM, chkdsk)
- All changes are reversible
- No third-party software is installed
- System backups are not modified

## Developed By
Newton  - Created for system administrators and power users who want a comprehensive, one-stop solution for Windows system maintenance and optimization.