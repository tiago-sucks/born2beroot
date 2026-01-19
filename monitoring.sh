#Arquitetura
val=$(uname -a)
printf "Architecture: %s\n" "$val"

#CPU
val=$(lscpu | grep Socket | awk '{print $2}')
printf "CPU physical: %s\n" "$val"

#CPU cores and threads
val=$(nproc)
printf "vCPU: %s\n" "$val"

#Memory usage
val1=$(free -m | grep Mem | awk '{print $3}')
val2=$(free -m | grep Mem | awk '{print $2}')
val3=$((val1 * 100 / val2))
printf "Memory Usage: %s/%sMB (%s%%)\n" "$val1" "$val2" "$val3"

#Disk usage
val1=$(df -h --block-size=M -x tempfs -x devtmpfs --total | tail -1 | awk '{print $3}' | cut -d M -f1)
val2=$(df -h --block-size=G -x tempfs -x devtmpfs --total | tail -1 | awk '{print $2}' | cut -d G -f1)
val3=$(df -h --block-size=M -x tempfs -x devtmpfs --total | tail -1 | awk '{print $3}' | cut -d M -f1)
printf "Disk Usage: %s/%s (%s)\n" "$val1" "$val2" "$val3"

#CPU load
val=$(mpstat 1 1 | grep "all" | awk '{print 100 - $13}')

