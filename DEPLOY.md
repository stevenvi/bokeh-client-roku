# Roku Client Deployment Guide

This document describes how to sideload the Roku client onto a local Roku device for development and testing.

## Prerequisites

- Roku device (any model with developer mode support)
- Roku device on the same network as your development machine
- The compiled Roku application package (`.zip` file)

## Step 1: Enable Developer Mode

1. On your Roku device remote, press the following buttons in sequence:
   - **Home** (3 times)
   - **Up** (2 times)
   - **Right** (1 time)
   - **Left** (1 time)
   - **Right** (1 time)
   - **Left** (1 time)
   - **Right** (1 time)

2. A menu should appear asking if you want to enable the installer and restart. Select **Yes**.

3. It will prompt you to enter a password. Set up a password. Note the IP address displayed on the installer screen (e.g., `http://192.168.1.100`).

4. The device will restart. 

## Step 2: Access Developer Application Installer

1. From your development machine, open a web browser.
2. Navigate to the IP address shown on your Roku (e.g., `http://192.168.1.100`).
3. You should see the **Developer Application Installer** web interface.
4. Log in with:
   - **Username:** `rokudev`
   - **Password:** The password you set during developer mode activation (or one of the default credentials if you didn't set one)

## Step 3: Create the Application Package

The application must be packaged as a `.zip` file containing:

```
bokeh-roku.zip
├── manifest
├── source/
│   └── main.brs
└── source/components/
    └── helloworld.xml
```

To create the package:

```bash
cd client-roku
zip -r bokeh-roku.zip manifest source/
```

**Important:** The `.zip` file must contain the files directly (not nested inside a folder). The manifest file must be in the root of the zip.

## Step 4: Upload to Device

1. In the Developer Application Installer web interface, locate the **Upload** or **Upload package** button.
2. Click the button and select your compiled `.zip` file.
3. Click **Install** to begin deployment.
4. Wait for the installation to complete. You should see a success message.

## Step 5: Test the Application

Once installed, the application will automatically launch on your Roku device.

## Limitations

- **Only one sideloaded application at a time:** If you sideload a different application, the previous sideloaded app will be automatically removed.
- **Device-specific:** Sideloading only works in developer mode on your local device. It will not persist across device reboots unless you re-enable developer mode.

## Removing Developer Mode

To exit developer mode and remove the sideloaded application:

1. On your Roku device, press **Home** to go to the home screen.
2. Go to **Settings** > **Developer options**.
3. Select **Disable installer and restart**.

The device will restart and return to normal mode, removing the sideloaded application.

## Troubleshooting

### "Cannot find device on network"
- Ensure your Roku device is on the same network as your development machine.
- Check the IP address displayed on the Roku's developer installer screen.
- Verify your Roku's IP address using `ping` or your router's DHCP list.

### "Failed to install"
- Verify the `.zip` file is properly formatted with `manifest` at the root level.
- Ensure the `manifest` file contains valid configuration (no syntax errors).
- Check that the `source/` directory exists and contains `main.brs`.

### "Application won't start"
- Check that `main.brs` is properly formatted and contains a valid BrightScript entry point.
- Review the Roku device logs by connecting to the telnet debug port (port 8085 on the device IP).

## Build and Deploy Script (Optional)

To automate the build and deploy process, you can use a Makefile or shell script:

```bash
#!/bin/bash
# deploy.sh - Build and deploy to Roku

ROKU_IP="$1"
ROKU_USER="rokudev"
ROKU_PASS="$2"

if [ -z "$ROKU_IP" ] || [ -z "$ROKU_PASS" ]; then
    echo "Usage: ./deploy.sh <roku_ip> <password>"
    exit 1
fi

# Create zip file
zip -r bokeh-roku.zip manifest source/ -x "*.DS_Store"

# Upload to device
echo "Uploading to $ROKU_IP..."
curl -F "archive=@bokeh-roku.zip" \
    -u "$ROKU_USER:$ROKU_PASS" \
    "http://$ROKU_IP:8080/plugin_install"

echo "Deploy complete!"
```

Usage:
```bash
./deploy.sh 192.168.1.100 your_password
```

## References

- [Roku Developer Setup](https://developer.roku.com/docs/developer-program/getting-started/developer-setup.md)
- [Roku Samples](https://github.com/rokudev/samples)
