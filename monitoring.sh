#!/bin/bash

arch=$(uname -a)

pycpu=$(LC_ALL=C lscpu | awk '/^Socket\(s\):/ {print $2}')

vcpu=$(nproc --all)

RAM_total=$(free -m | awk '/^Mem:/ {print $2}')
RAM_used=$(free -m | awk '/^Mem:/ {print $3}')
RAM_percent=$(free -m  | awk '/^Mem:/ {printf "%.2f", $3/$2*100}')

disk_used=$(LC_ALL=C df -m -x tmpfs -x devtmpfs --total | awk '/^total / {print $3}')
disk_total=$(LC_ALL=C df -m -x tmpfs -x devtmpfs --total | awk '/^total /  {printf "%.0f", $2/1024}')
disk_percent=$(LC_ALL=C df -m -x tmpfs -x devtmpfs --total | awk '/^total / {print $5}')

CPU_load=$(LC_ALL=C top -b -n 2 -d 1 | grep '^%Cpu(s)' | tail -n 1 | awk '{printf "%.1f", 100-$8}')

last_boot=$(who -b | awk '{print $3, $4}')

if lsblk -no TYPE | grep -q '^lvm$'; then
	lvm="yes"
else
	lvm="no"
fi

TCP_conection=$(ss -Htn state established | wc -l)

user_log=$(who | awk '{print $1}' | sort -u | wc -l)

interface=$(ip route show default | awk 'NR==1 {print $5}')
IP=$(ip -4 -o addr show dev "$interface" | awk 'NR==1 {print $4}' | cut -d/ -f1)
MAC=$(cat "/sys/class/net/$interface/address")

sudo_count=$(grep 'COMMAND=' /var/log/sudo/sudo.log | wc -l)

#affichage :
{
echo "#Architecture: $arch"
echo "#CPU physical: $pycpu"
echo "#vCPU: $vcpu"
echo "#Memory Usage: $RAM_used/${RAM_total}MB ($RAM_percent%)"
echo "#Disk Usage:  $disk_used/${disk_total}Gb ($disk_percent)"
echo "#CPU load: $CPU_load%"
echo "#Last boot: $last_boot"
echo "#LVM use: $lvm"
echo "#TCP Connections: $TCP_conection ESTABLISHED"
echo "#User log: $user_log"
echo "#Network: IP $IP ($MAC)"
echo "#Sudo: $sudo_count cmd"
} | wall
