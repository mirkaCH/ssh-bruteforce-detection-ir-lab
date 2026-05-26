\# Incident Report: SSH Brute Force Detection



\## Incident Title



SSH Brute Force Followed by Successful Login



\## Date and Time



19 May, 09:01-09:15



\## Severity



High



\## Affected System



Linux SSH Server



\## Affected User



ubuntu



\## Source IP Address



203.0.113.90



\## Summary



Multiple failed SSH login attempts were observed from the external IP address `203.0.113.90`. The attacker attempted to authenticate using several usernames, including `root`, `admin`, `test`, and `ubuntu`.



After several failed attempts, the same IP address successfully logged in as `ubuntu`. Shortly after the successful login, the user executed suspicious privileged commands, including an attempt to read `/etc/shadow`.



\## Timeline



| Time | Event |

|---|---|

| 09:01:04 | Failed SSH login for root from 203.0.113.90 |

| 09:01:11 | Failed SSH login for admin from 203.0.113.90 |

| 09:01:19 | Failed SSH login for invalid user test from 203.0.113.90 |

| 09:01:27 | Failed SSH login for ubuntu from 203.0.113.90 |

| 09:01:35 | Failed SSH login for ubuntu from 203.0.113.90 |

| 09:01:44 | Failed SSH login for root from 203.0.113.90 |

| 09:01:52 | Failed SSH login for admin from 203.0.113.90 |

| 09:02:08 | Successful SSH login for ubuntu from 203.0.113.90 |

| 09:02:20 | ubuntu executed sudo whoami |

| 09:02:31 | ubuntu attempted to read /etc/shadow |

| 09:15:00 | CTF flag identified |



\## Evidence



Key evidence found in the logs:



```text

Failed password for root from 203.0.113.90

Failed password for admin from 203.0.113.90

Failed password for ubuntu from 203.0.113.90

Accepted password for ubuntu from 203.0.113.90

COMMAND=/bin/cat /etc/shadow

