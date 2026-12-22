#! /bin/bash

echo "#######################################"
echo " SYSTEMINFO - LINUX"
echo "#######################################"
echo ""
echo "[*] --- Användare med aktivt shell ---"
w
echo ""
echo "######################################"
echo "[*] --- OS, kernel och arkitektur info ---"
echo ""
uname -a
echo "######################################"
echo "[*] --- CPU och Memory info ---"
echo ""
cat /proc/cpuinfo | grep -m 1 "model name"
cat /proc/meminfo | grep "MemTotal"
echo ""
echo "######################################"
echo "[*] --- Netvärk Info ? ---[*]"
sudo netstat -atu
echo ""
