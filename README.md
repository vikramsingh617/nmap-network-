# Mini Project 2: NMAP — Network Discovery & Security Auditing

## Objective
Learn to use **Nmap** (Network Mapper) for network discovery and security
auditing: performing network scans, identifying active hosts, detecting
open ports, and understanding basic network-reconnaissance techniques
used in cybersecurity.

> ⚠️ **Ethical & Legal Notice**
> Only scan systems you **own** or have **explicit written permission**
> to test (e.g., your own home lab, a VM you control, or a platform like
> TryHackMe / Hack The Box that is built for this purpose). Scanning
> networks or hosts without authorization is illegal in most
> jurisdictions and violates the terms of most networks. All example
> output in this repository was generated against **`scanme.nmap.org`**
> (a host the Nmap project explicitly provides for learning/testing)
> and **localhost** — nothing else was scanned.

## What is Nmap?
Nmap is an open-source tool for network discovery and security auditing.
It sends specially crafted packets to target hosts and analyzes the
responses to determine:
- Whether a host is up (**host discovery**)
- Which ports are open, closed, or filtered (**port scanning**)
- Which service and version is running on each open port
  (**service/version detection**)
- Which operating system the target is likely running (**OS detection**)

## Project structure
```
nmap-network-recon/
├── README.md                       <- this file
├── scripts/
│   ├── host_discovery.sh           <- ping sweep / host discovery
│   ├── port_scan.sh                <- TCP SYN / connect scans
│   ├── service_version_scan.sh     <- service & version detection
│   ├── os_detection.sh             <- OS fingerprinting
│   ├── full_audit.sh               <- runs everything, saves a report
│   └── nmap_report_parser.py       <- parses Nmap XML output into a clean summary
├── sample_output/
│   ├── host_discovery.txt
│   ├── port_scan.txt
│   ├── service_version_scan.txt
│   └── full_audit_report.xml
└── docs/
    └── SCAN_TYPES_CHEATSHEET.md    <- reference notes on scan types/flags
```

## Prerequisites
- Nmap installed:
  - Debian/Ubuntu: `sudo apt install nmap`
  - macOS: `brew install nmap`
  - Windows: download from https://nmap.org/download.html
- Python 3.8+ (only needed for `nmap_report_parser.py`)

## Usage

### 1. Host discovery — find live hosts on a network
```bash
bash scripts/host_discovery.sh 192.168.1.0/24
```

### 2. Port scanning — find open ports on a target
```bash
bash scripts/port_scan.sh scanme.nmap.org
```

### 3. Service & version detection
```bash
bash scripts/service_version_scan.sh scanme.nmap.org
```

### 4. OS detection (requires root/sudo — uses raw sockets)
```bash
sudo bash scripts/os_detection.sh scanme.nmap.org
```

### 5. Full audit (runs discovery + port scan + service scan, saves XML + text report)
```bash
bash scripts/full_audit.sh scanme.nmap.org
python3 scripts/nmap_report_parser.py sample_output/full_audit_report.xml
```

## Scan types covered
| Flag | Name | What it does |
|---|---|---|
| `-sn` | Ping scan | Host discovery only, no port scan |
| `-sS` | TCP SYN scan | Fast, stealthy "half-open" scan (needs root) |
| `-sT` | TCP connect scan | Full TCP handshake, works without root |
| `-sU` | UDP scan | Scans UDP ports (slower) |
| `-sV` | Version detection | Identifies service + version on open ports |
| `-O`  | OS detection | Fingerprints the target OS |
| `-A`  | Aggressive scan | Combines `-sV -O -sC` + traceroute |
| `-p-` | All ports | Scans all 65535 TCP ports instead of the default top 1000 |
| `-T4` | Timing template | Faster scan timing (0=slowest, 5=fastest) |
| `-oX` | XML output | Saves results in machine-readable XML for the parser script |

See `docs/SCAN_TYPES_CHEATSHEET.md` for a fuller reference.

## Learning outcomes
- Understand the reconnaissance phase of a security assessment / the
  attacker kill-chain, and why it matters for defenders too (you can't
  protect a host you don't know is exposed).
- Practice reading Nmap's text and XML output.
- Understand the difference between a SYN scan and a full connect scan,
  and why SYN scans need elevated privileges.
- Learn responsible scanning practice: authorization first, always.

## Sample output
See `sample_output/` for real Nmap output captured against
`scanme.nmap.org`, the Nmap project's official public test target.
