\# Detection Logic: SSH Brute Force



\## Detection Goal



Detect possible SSH brute-force activity where a single source IP address generates multiple failed login attempts within a short time period, especially if followed by a successful login.



\## Detection Rule Description



Trigger an alert when:



\- one source IP generates 5 or more failed SSH login attempts

\- the attempts occur within approximately 10 minutes

\- multiple usernames are targeted

\- a successful login occurs from the same IP shortly after the failed attempts



\## Human-Readable Detection Logic



IF source\_ip has 5 or more "Failed password" events  

AND service is SSH  

AND time window is 10 minutes or less  

THEN generate a brute-force alert



IF the same source\_ip later has an "Accepted password" event  

THEN escalate the alert as possible account compromise



\## Example Linux Investigation Commands



```bash

grep "Failed password" auth.log

grep "Failed password" auth.log | grep "203.0.113.90"

grep "Failed password" auth.log | grep "203.0.113.90" | wc -l

grep "Accepted password" auth.log | grep "203.0.113.90"

