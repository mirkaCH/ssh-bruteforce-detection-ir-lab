\# Solution: SSH Brute Force Detection \& Incident Response Lab



\## Suspicious IP Address



The suspicious source IP address is:



`203.0.113.90`



\## Attack Type



The activity indicates:



`SSH brute-force attack`



\## Targeted Usernames



The attacker attempted to log in as multiple users:



\- root

\- admin

\- test

\- ubuntu



\## Compromised User



The successful login occurred for:



`ubuntu`



\## Flag



`flag{ssh\_bruteforce\_detected}`



\## Evidence



Useful commands used during the investigation:



```bash

cat auth.log

grep "Failed password" auth.log

grep "Accepted password" auth.log

grep "203.0.113.90" auth.log

grep "Failed password" auth.log | grep "203.0.113.90" | wc -l

grep "203.0.113.90" auth.log | sort

grep "flag" auth.log

