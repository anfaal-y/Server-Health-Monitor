# 🖥️ Server Health Monitor (Bash + Linux + Git)

**Server Health Monitoring** script written in **Bash** for Linux systems.  
This script performs essential health checks and automatically attempts to recover failed services.

---

## 📌 What This Script Does

The script performs the following checks:

- ✅ Disk usage check on `/` partition
- ✅ Memory availability check
- ✅ Monitors important services listed in `services.conf`
- ✅ Automatically restarts services if they are down
- ✅ Writes all output to a timestamped log file

---

## 🛠️ Technologies Used

- Ubuntu Linux (VirtualBox VM)
- Bash / Shell scripting
- Linux commands
- Git & GitHub

---

## 📂 Project Structure

server-health-monitor/

├── monitor.sh

├── services.conf

├── logs/

└── README.md

---

## ⚙️ How the Script Works

### Disk Check

\`\`\`
df / | awk 'NR==2 {print $5}'
\`\`\`

Warns if usage > 80%.

### Memory Check

\`\`\`
free | awk '/Mem:/ {print $4}'
\`\`\`

Warns if free memory is low.

### Service Monitoring

- Reads services from `services.conf`
- Checks status using `systemctl`
- Restarts service if down

### Logging

All output is written to:

\`\`\`
./logs/monitor.log
\`\`\`

---

## ▶️ How to Use

\`\`\`
chmod +x monitor.sh
./monitor.sh
cat logs/monitor.log
\`\`\`

Edit `services.conf` to add services like:


- ssh
- cron
- networking


---

## ⏰ Automate with Cron

\`\`\`
crontab -e
\`\`\`

Add:

\`\`\`
*/5 * * * * /full/path/to/monitor.sh
\`\`\`

---
