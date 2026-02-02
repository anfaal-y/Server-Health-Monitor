#!/bin/bash
set -Eeou pipefail

LOG_DIR="./logs"
LOG_FILE="$LOG_DIR/monitor.log"
SERVICE_FILE="services.conf"

mkdir -p "$LOG_DIR"

log() {
  echo "$(date '+%F %T') - $1" | tee -a "$LOG_FILE"
}

check_disk() {
  usage=$(df / | awk 'NR==2 {print $5}' | tr -d '%')
  if [ "$usage" -gt 80 ]; then
    log "WARNING: Disk usage is ${usage}%"
  else
    log "Disk usage normal: ${usage}%"
  fi
}

check_memory() {
  free_mem=$(free |awk '/Mem:/ {print $4}')
  if [ "$free_mem" -lt 200000 ]; then
    log "WARNING: Low memory available"
  else
    log "Memory status OK"
  fi
}

check_services(){
  while read -r service; do
    if systemctl is-active --quiet "$service"; then
      log "Service $service is running" 
    else
      log "Service $service is Down - restarting"
      systemctl restart "$service"
    fi
  done < "$SERVICE_FILE"
}

main() {
  log "==== Health Check Started ===="
  check_disk
  check_memory
  check_services
  log "==== Health Check Finished ===="
}

main 
