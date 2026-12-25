Pwned! Knäckte alla lösenord på under en minut  
![pwned.png](pwned.png)

Uppgiften går ut på att generera slumpmässiga lösenord och MD5-hasher av de, och att sedan använda sig av hashcat för att knäcka de. 

# my_passwords.txt: 
innehåller mina lösenord hasher

# crack-hash.sh:
är bash-skripten som knäcker hasharna med hashcat

# safe-hash.py:
modifierade python-skript som genererar enbart lösenord hashar  med tillräcklig längd för att motstå rainbow tables
