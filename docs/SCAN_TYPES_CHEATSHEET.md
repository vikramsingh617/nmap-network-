# Nmap Scan Types — Cheat Sheet

## Host discovery
```bash
nmap -sn <target>          # Ping scan only, no port scan
nmap -sn 192.168.1.0/24    # Sweep an entire subnet
```

## Port scanning
```bash
nmap -sS <target>          # TCP SYN scan (stealthy, needs root)
nmap -sT <target>          # TCP connect scan (no root needed)
nmap -sU <target>          # UDP scan (slower, often needed for DNS/SNMP/etc.)
nmap -p 22,80,443 <target> # Scan specific ports
nmap -p- <target>          # Scan all 65535 ports
nmap -F <target>           # Fast scan (top 100 ports only)
```

## Service & OS detection
```bash
nmap -sV <target>          # Detect service + version on open ports
nmap -O  <target>          # OS fingerprinting (needs root)
nmap -A  <target>          # Aggressive: -sV -O -sC + traceroute
```

## Timing
```bash
nmap -T0 <target>          # Paranoid (very slow, IDS evasion)
nmap -T2 <target>          # Polite
nmap -T4 <target>          # Aggressive (common default for labs)
nmap -T5 <target>          # Insane (fastest, easily detected)
```

## Output formats
```bash
nmap -oN scan.txt <target>   # Normal text output
nmap -oX scan.xml <target>   # XML output (machine-readable)
nmap -oG scan.gnmap <target> # Greppable output (legacy)
nmap -oA scan <target>       # All three formats at once (scan.txt/.xml/.gnmap)
```

## Useful combos used in this project
```bash
# Full authorized audit with saved reports
nmap -sV -T4 -oX report.xml -oN report.txt <target>

# Quick "what's open" check
nmap -sT -T4 -p 1-1000 <target>
```

## Reading the state column
| State | Meaning |
|---|---|
| `open` | An application is actively accepting connections on that port |
| `closed` | Port is reachable but nothing is listening |
| `filtered` | A firewall/ACL is blocking Nmap's probe — can't tell if open or closed |
| `unfiltered` | Port is reachable but Nmap can't determine open/closed (rare, ACK scans) |

## Why reconnaissance matters for defenders
Everything Nmap does here mirrors the first phase of a real attack
(reconnaissance / footprinting). Running these scans against your own
infrastructure regularly — and closing anything you find open that
shouldn't be — is one of the simplest, highest-value defensive habits
in security operations.
