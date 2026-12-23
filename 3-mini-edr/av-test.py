import platform
system = platform.system()
if system == "Windows":
    print("Windows upptäckt. Scriptet fortsätter")
elif system == "Linux":
    print("Linux upptäckt. Detta script är avsett för Windows")
    exit()
elif system == "Darwin":
    print("macOS upptäckt. Detta script är avsett för Windows")
    exit()
else: 
    print (f"Okänt operativsystem ({system}) upptäckt. Detta script är avsett för Windows. Avbryter Körning")
    exit()
import hashlib

eicar_str = r"X5O!P%@AP[4\PZX54(P^)7CC)7}$EICAR-STANDARD-ANTIVIRUS-TEST-FILE!$H+H*"

# Beräkna SHA-256 IOC och skriv ut en klickbar länk till VirusTotal
sha256_hash = hashlib.sha256(eicar_str.encode("utf-8")).hexdigest()
print(f"[*] EICAR SHA-256 : {sha256_hash}")
print(f"[*] VirusTotal    : https://www.virustotal.com/gui/file/{sha256_hash}")


with open("eicar.txt", "w", encoding="ascii") as file:
    file.write(eicar_str)

import time
time.sleep(3)

try:
    with open("eicar.txt", "r", encoding="ascii") as file:
        fil_innehåll = file.read()

    if fil_innehåll == eicar_str:
        print("Filen ej borttagen")
    else:
        print("Filen är borttagen")
except Exception as e:
    print("Filen kunde inte hittas")
    print("AV har tagit bort/karantänat filen")
