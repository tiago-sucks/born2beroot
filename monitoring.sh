#Architecture
arch=$(uname -a)
printf "#Architecture: $arch\n"

#CPU physical
cpuf=$(lscpu | grep Socket | awk '{print $2}')
printf "#CPU physical: $cpuf\n"

#CPU virtual
cpuv=$(nproc)
printf "#vCPU: $cpuv\n"

#RAM usage
ram_total=$(free -m | grep Mem | awk '{print $2}')
ram_use=$(free -m | grep Mem | awk '{print $3}')
ram_percent=$(free -m | grep Mem | awk '{printf "%.2f", $3/$2*100}')
printf "Memory Usage: $ram_use/${ram_total}MB ($ram_percent%%)\n"

#Disk usage
d_total=$(df -m | grep "/dev/" | grep -v "/boot" | awk '{sum_t += $2} END {print sum_t/1024}')
d_use=$(df -m | grep "/dev/" | grep -v "/boot" | awk '{sum_u += $3} END {print sum_u/1024}')
d_percent=$(df -m | grep "/dev/" | grep -v "/boot" | awk '{total += $2; used += $3} END {print used/total*100}')
printf "Disk Usage: %.1fGb/%.1fGb (%.2f%%)\n" "$d_use" "$d_total" "$d_percent"

#CPU load
cpul=$(top -bn1 | grep 'Cpu(s)' | awk '{idle=$8; if(idle>=100) print 0; else print 100-idle}')
printf "CPU load: %.2f%%\n" "$cpul"

#Last boot
lb=$(who -b | awk '{print $3, $4}')
printf "Last boot: $lb\n"

#LVM use
lvmu=$(lsblk | grep -q "lvm" && echo yes || echo no)
printf "LVM use: $lvmu\n"

#TCP connections
tcpc=$(($(ss -t state established | wc -l)-1))
printf "Connections TCP: $tcpc ESTABLISHED\n"

#User log
ulog=$(who | grep -v seat | wc -l)
printf "User log: $ulog\n"

#Network
ip=$(hostname -I | awk '{print $1}')
mac=$(ip link show $(ip route | awk '/default/ {print $5}') | awk '/link\/ether/ {print $2}')
printf "Network: IP $ip ($mac)\n"

#Sudo usage
sudo_use=$(grep "COMMAND=" /var/log/sudo/sudo_config | wc -l)
printf "Sudo: $sudo_use cmd\n"
