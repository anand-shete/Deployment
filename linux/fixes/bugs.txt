// How to fix usb 1-10: device descriptor read/64, error -110
This error arises when the Bluetooth kernel module (usually btusb) fails to load or communicate with the internal Bluetooth chipset. In most cases, this occurs due to Realtek or MediaTek Bluetooth chips using proprietary firmware not properly supported by the Linux kernel.There are two ways to fix this:
1. Buy a Bluetooth dongle of Rs. 500 that works with btusb generic driver.
2. Disable the kernel from loading the Bluetooth USB driver by black listing then. Create/modify the file:
sudo nano /etc/modprobe.d/blacklist-btusb.conf and add the following 
    blacklist btusb
    blacklist btrtl
    blacklist btbcm
    blacklist btintel
Now, stop and disable the bluetooth services
    sudo systemctl disable bluetooth.service
    sudo systemctl stop bluetooth.service
Also, mask them to make it completely unavailable
    sudo systemctl mask bluetooth.service
Now, reboot and note that Linux should not try to load the module which will increase the boot time.



// Update the ASUS drivers on Linux
Download the latest BIOS update .zip or .exe from the ASUS support site.
Extract the .exe (Linux can open .exe archives using tools like innoextract, 7z, or wine).
Inside, you'll find a .CAP or .ROM file — this is the actual firmware.
Format a USB drive to FAT32.
Place the .CAP file on it.
Reboot and enter BIOS → Go to Advanced > ASUS EZ Flash 3 Utility
Select the USB drive and flash the firmware.



// VS Code closing automatically after pressing Alt key
We need to disable the Repeat keys settings like 
    Settings -> Accessibility -> Typing -> Typing Assist -> Repeat Keys -> Disable