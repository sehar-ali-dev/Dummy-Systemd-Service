# Dummy Systemd Service Project

Yeh project ek simple systemd service ka example hai jo background mein continuously chalta hai aur har 5 second mein "Hello from Dummy Service" print karta hai.

## 📁 Files

- **dummy.sh** - Main shell script jo service ke liye kaam karta hai
- **dummy.service** - Systemd service configuration file
- **setup.sh** - Automatic setup script (service install karne ke liye)
- **teardown.sh** - Automatic removal script (service uninstall karne ke liye)

## 🚀 WSL Mein Setup Karne Ka Tareeqa

### Method 1: Automatic Setup (Recommended)

1. WSL terminal kholein aur is directory mein jayein:
```bash
cd "/home/seharali/Dummy Systemd Service"
```

2. Setup script ko run karein:
```bash
bash setup.sh
```

3. Setup script apne aap saare steps complete kar dega:
   - Script ko executable banayega
   - /usr/local/bin mein copy karega
   - Service file ko /etc/systemd/system mein copy karega
   - Systemd daemon reload karega
   - Service enable karega
   - Service start karega

### Method 2: Manual Setup

Agar aap manual setup karna chahte hain:

```bash
# Step 1: Script ko executable banao
chmod +x dummy.sh

# Step 2: Script ko /usr/local/bin mein copy karo
sudo cp dummy.sh /usr/local/bin/dummy.sh

# Step 3: Service file ko /etc/systemd/system mein copy karo
sudo cp dummy.service /etc/systemd/system/dummy.service

# Step 4: Systemd daemon reload karo
sudo systemctl daemon-reload

# Step 5: Service enable karo (boot pe auto-start)
sudo systemctl enable dummy.service

# Step 6: Service start karo
sudo systemctl start dummy.service
```

## 🚀 Linux Server Mein Setup Karne Ka Tareeqa

### Method 1: Automatic Setup

1. Files ko server par upload karein (SCP/SFTP ya Git ke through)
2. Directory mein jayein:
```bash
cd /path/to/Dummy\ Systemd\ Service
```

3. Setup script run karein:
```bash
sudo bash setup.sh
```

### Method 2: Manual Setup

```bash
# Step 1: Script ko executable banao
chmod +x dummy.sh

# Step 2: Script ko /usr/local/bin mein copy karo
sudo cp dummy.sh /usr/local/bin/dummy.sh

# Step 3: Service file ko /etc/systemd/system mein copy karo
sudo cp dummy.service /etc/systemd/system/dummy.service

# Step 4: Systemd daemon reload karo
sudo systemctl daemon-reload

# Step 5: Service enable karo
sudo systemctl enable dummy.service

# Step 6: Service start karo
sudo systemctl start dummy.service
```

## 📊 Service Management Commands

### Status Check Karna
```bash
sudo systemctl status dummy.service
```
Output mein "active (running)" dikhai dega agar service chal raha hai.

### Logs Dekhna
```bash
# Live logs dekho (real-time)
sudo journalctl -u dummy.service -f

# Last 50 lines dekho
sudo journalctl -u dummy.service -n 50

# Logs from boot se dekho
sudo journalctl -u dummy.service --since boot
```

### Service Stop Karna
```bash
sudo systemctl stop dummy.service
```

### Service Restart Karna
```bash
sudo systemctl restart dummy.service
```

### Service Disable Karna (Boot pe auto-start band karo)
```bash
sudo systemctl disable dummy.service
```

### Service Delete Karna
Automatic teardown script use karein:
```bash
bash teardown.sh
```

Ya manual delete:
```bash
sudo systemctl stop dummy.service
sudo systemctl disable dummy.service
sudo rm /etc/systemd/system/dummy.service
sudo rm /usr/local/bin/dummy.sh
sudo systemctl daemon-reload
```

## 🔍 Verification

Service ka status check karne ke liye:
```bash
sudo systemctl status dummy.service
```

Expected output:
```
● dummy.service - Dummy Systemd Background Service
     Loaded: loaded (/etc/systemd/system/dummy.service; enabled; vendor preset: enabled)
     Active: active (running) since ...
   Main PID: ... (dummy.sh)
      Tasks: 2 (limit: 4915)
     Memory: ...
        CPU: ...
```

Logs mein har 5 second mein:
```
Hello from Dummy Service
Hello from Dummy Service
...
```

## 🛠️ Troubleshooting

### Service start nahi ho raha?
```bash
# Error logs check karo
sudo journalctl -u dummy.service -n 50 --no-pager

# Service file syntax check karo
sudo systemd-analyze verify /etc/systemd/system/dummy.service
```

### Script permission error?
```bash
sudo chmod +x /usr/local/bin/dummy.sh
```

### Service already exists?
```bash
# Pehle purana service stop karo
sudo systemctl stop dummy.service
sudo systemctl disable dummy.service
# Phir naya setup karo
```

## 📝 Service File Explanation

```ini
[Unit]
Description=Dummy Systemd Background Service  # Service ka description
After=network.target                           # Network start hone ke baad service start ho

[Service]
Type=simple                                    # Simple service type
ExecStart=/usr/local/bin/dummy.sh              # Command jo run hoga
Restart=always                                 # Agar crash ho to auto-restart
RestartSec=5                                   # Restart se pehle 5 second wait
StandardOutput=journal                         # Output systemd journal mein jayega
StandardError=journal                          # Errors bhi journal mein jayenge
User=root                                      # Root user se run hoga

[Install]
WantedBy=multi-user.target                     # Multi-user mode mein enable hoga
```

## 🔒 Security Notes

- Yeh dummy service root user se chal raha hai
- Production mein specific non-root user create karna better hai
- Service ke liye separate user group create kar sakte hain
- Firewall rules apply karne ka farsad rakhein agar network access chahiye

[## 📚 Additional Resources

- Systemd documentation: https://www.freedesktop.org/software/systemd/man/
- systemctl manual: `man systemctl`
- journalctl manual: `man journalctl`]

(https://roadmap.sh/projects/dummy-systemd-service)
