#! /bin/bash

echo "#######################################"
echo " SYSTEMINFO - LINUX"
echo "#######################################"
echo ""
echo "#######################################"
echo "[*] --- Aktiva Användare just nu  ---"
echo "#######################################"
w
echo ""
echo "######################################"
echo "[*]--- Sista 5 inloggningarna--------"
echo "######################################"
last -n 5
echo ""
echo "######################################"
echo "[*] --- OS, kernel och arkitektur info ---"
echo "#####################################"
echo ""
uname -a
echo "######################################"
echo "[*] --- CPU, Memory info och Diskutrymme ---"
echo "######################################"
echo ""
cat /proc/cpuinfo | grep -m 1 "model name"
cat /proc/meminfo | grep "MemTotal"
free -h
df -h
echo ""
echo "######################################"
echo "[*] --- Netvärk Info ? ---[*]"
echo "######################################"
ip -br a
netstat -atu
ip route | grep default
echo ""
