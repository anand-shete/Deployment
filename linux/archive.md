





| Optimization Area     | What We Should Do                                         |
| --------------------- | --------------------------------------------------------- |
| Display Stack         | Use **Wayland** if supported                              |
| GPU Drivers           | Ensure **Mesa + correct VA-API drivers** for Intel/AMD    |
| App Format            | Prefer **APT** or **Flatpak** over Snap                   |
| Rendering             | Ensure no `llvmpipe` fallback (via `glxinfo`)             |
| Startup Speed         | Benchmark `time <app>` and switch to faster build if slow |
| Hardware Video Decode | Install `intel-media-va-driver-non-free` or AMD firmware  |


// PATH variable
systemctl start <unit>
    Start (activate) the service/unit defined by the unit file

systemctl stop <unit>
    Stop (deactivate) stops the running service/unit.

systemctl status <unit | PID>
    Show runtime status of one or more units.

systemctl enable <unit | path>
    Enable one or more unit files to be started automatically at boot.

systemctl disable <unit>
    This disables a unit from starting at boot.


lspci -nnk | grep -i vga -A 3
    To check the model number of your graphics card

sudo ufw allow 6881
    configure Ubuntu’s firewall (UFW) to allow incoming and outgoing traffic on port 6881