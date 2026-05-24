# facetimehd-reinstall

Automatically rebuild and load the [facetimehd](https://github.com/patjak/bcwc_pcie) iSight webcam driver on Linux after a kernel update.

## Usage

```bash
sudo bash webcam-reinstall.sh
```

The script:
- Checks if the module is already built for the running kernel — if so, just loads it and exits
- Otherwise installs dependencies, builds the firmware and driver from source, and loads the module
- Cleans up temporary build files automatically

## Auto-run on boot (systemd)

```bash
sudo cp facetimehd-check.service /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable facetimehd-check.service
```

This runs the script at every boot. If the kernel hasn't changed, it skips the rebuild and loads the module instantly.
