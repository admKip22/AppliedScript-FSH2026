import platform
import hashlib
from pathlib import Path
import time

system = platform.system()

if system == "Windows":
    print("Windows discovered. The script will continue...")

elif system == "Linux":
    print("Linux discovered. This script is meant for windows. Exiting...")
    exit()

elif system == "Darwin":
    print("macOS discovered. This script is meant for windows. Exiting...")
    exit()

else:
    print(f"Unknown operating system ({system}). This script is meant for windows. Exiting...")
    exit()

eicar_str = r"X5O!P%@AP[4\PZX54(P^)7CC)7}$EICAR-STANDARD-ANTIVIRUS-TEST-FILE!$H+H*"

sha256_hash = hashlib.sha256(eicar_str.encode("utf-8")).hexdigest()
print(f"[*] EICAR SHA-256 : {sha256_hash}")
print(f"[*] VirusTotal    : https://www.virustotal.com/gui/file/{sha256_hash}")

catalog = Path.home() / "Downloads"
catalog.mkdir(parents=True, exist_ok=True)
file = catalog / "AV-TEST-NOT-DANGEROUS.txt"


try:
    with open(file, "w", encoding="ascii", newline="") as f:
        f.write(eicar_str)

    print(f"File saved as: {file}")

    time.sleep(3)

    with open(file, "r") as f:
        file_content = f.read()
    
    
    if(file_content == eicar_str):
        print("File does not seem to have been detected yet...") 

       
    
except OSError as e:
    print("[!!!] File can not be read.")
    print("[!!!] The file has been quarantined!")
    print("[---] Your AV/EDR is working as intended.")