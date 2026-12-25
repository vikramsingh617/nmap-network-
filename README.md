# Mini Project 2: Nmap — Network Discovery & Security Auditing

An educational project on using **Nmap** (Network Mapper) for network
discovery and security auditing: finding live hosts, detecting open ports,
identifying services/versions, fingerprinting operating systems, and
turning raw scan output into a clean summary report. Includes ready-to-run
Bash scripts, a Python XML report parser, a scan-types cheat sheet, and
sample output.

> ⚠️ **Ethical & legal notice:** Only scan systems you **own** or have
> **explicit written permission** to test (your own home lab, a VM you
> control, or a practice platform such as TryHackMe / Hack The Box).
> Scanning networks or hosts without authorisation is illegal in most
> jurisdictions. The sample output in `sample_output/` was captured
> against **localhost (`127.0.0.1`)**; the script examples below use
> `scanme.nmap.org`, a host the Nmap project explicitly provides for
> learning/testing.

## What is Nmap?

Nmap is an open-source tool for network discovery and security auditing. It
sends specially crafted packets to target hosts and analyses the responses
to determine:

- Whether a host is up (**host discovery**)
- Which ports are open, closed, or filtered (**port scanning**)
- Which service and version runs on each open port (**service/version detection**)
- Which operating system the target is likely running (**OS detection**)

## Project structure

```
nmap-network-/
├── README.md
├── scripts/
│   ├── host_discovery.sh        # ping sweep / host discovery (nmap -sn)
│   ├── port_scan.sh             # TCP SYN (-sS, root) / connect (-sT) scans
│   ├── service_version_scan.sh  # service & version detection (nmap -sV)
│   ├── os_detection.sh          # OS fingerprinting (nmap -O, needs sudo)
│   ├── full_audit.sh            # combined scan, saves XML + text reports
│   └── nmap_report_parser.py    # parses Nmap XML output into a clean summary
├── sample_output/
│   ├── host_discovery.txt
│   ├── port_scan.txt
│   ├── service_version_scan.txt
│   └── full_audit_report.xml
└── docs/
    └── SCAN_TYPES_CHEATSHEET.md # reference notes on scan types/flags
```

## Tools & tech

- **Nmap** — install via `sudo apt install nmap` (Debian/Ubuntu) or
  `brew install nmap` (macOS); on Windows, download it from the official
  Nmap website
- **Bash** scripts wrapping the scan types above
- **Python 3** (standard library only, `xml.etree`) for
  `scripts/nmap_report_parser.py`

## How to use

Run these only against authorised targets (see the notice above):

```bash
# 1. Host discovery — find live hosts on your own network
bash scripts/host_discovery.sh 192.168.1.0/24

# 2. Port scanning — open ports on a target (optional port range, default 1-1000)
bash scripts/port_scan.sh scanme.nmap.org

# 3. Service & version detection
bash scripts/service_version_scan.sh scanme.nmap.org

# 4. OS detection (requires root/sudo — uses raw sockets)
sudo bash scripts/os_detection.sh scanme.nmap.org

# 5. Full audit — saves XML + text reports into sample_output/
bash scripts/full_audit.sh scanme.nmap.org
python3 scripts/nmap_report_parser.py sample_output/full_audit_report.xml
```

## Scan types covered

Used by the scripts: `-sn` (ping/host discovery), `-sS` (TCP SYN),
`-sT` (TCP connect), `-sV` (version detection), `-O` (OS detection),
`-T4` (faster timing), `-oX` / `-oN` (XML / normal output).

Also documented in `docs/SCAN_TYPES_CHEATSHEET.md` (reference only, not
wrapped by a script): `-sU` (UDP scan), `-A` (aggressive scan), `-p-`
(all 65535 ports), `-F` (fast scan), timing templates `-T0`–`-T5`, and
output formats `-oG` / `-oA`.

## Sample output

See `sample_output/` for Nmap output captured against localhost
(`127.0.0.1`), including `full_audit_report.xml`, which you can feed
straight to the parser script above.

## Learning outcomes

- Understand the reconnaissance phase of a security assessment, and why it
  matters for defenders: you can't protect a host you don't know is exposed.
- Practise reading Nmap's text and XML output.
- Understand SYN vs. full connect scans, and why SYN scans need elevated
  privileges.
- Learn responsible scanning practice: authorisation first, always.

## Author

**Vikram Singh**
- GitHub: https://github.com/vikramsingh617
- LinkedIn: http://www.linkedin.com/in/vikramsingh617
