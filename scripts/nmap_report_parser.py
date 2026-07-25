#!/usr/bin/env python3
"""
nmap_report_parser.py
----------------------
Parses Nmap's XML output (-oX) into a clean, human-readable summary
table. Useful for turning a raw scan report into something you can
drop straight into a project write-up.

Usage:
    python3 nmap_report_parser.py <path_to_nmap_output.xml>
"""

import sys
import xml.etree.ElementTree as ET


def parse_nmap_xml(path: str):
    tree = ET.parse(path)
    root = tree.getroot()

    scan_info = root.find("scaninfo")
    scan_type = scan_info.get("type") if scan_info is not None else "unknown"
    num_services = scan_info.get("numservices") if scan_info is not None else "?"

    hosts_summary = []

    for host in root.findall("host"):
        status = host.find("status")
        state = status.get("state") if status is not None else "unknown"

        address_el = host.find("address")
        address = address_el.get("addr") if address_el is not None else "unknown"

        hostname_el = host.find("hostnames/hostname")
        hostname = hostname_el.get("name") if hostname_el is not None else ""

        ports = []
        ports_el = host.find("ports")
        if ports_el is not None:
            for port in ports_el.findall("port"):
                port_id = port.get("portid")
                protocol = port.get("protocol")
                state_el = port.find("state")
                port_state = state_el.get("state") if state_el is not None else "?"

                service_el = port.find("service")
                service_name = service_el.get("name") if service_el is not None else "?"
                product = service_el.get("product", "") if service_el is not None else ""
                version = service_el.get("version", "") if service_el is not None else ""

                ports.append(
                    {
                        "port": port_id,
                        "protocol": protocol,
                        "state": port_state,
                        "service": service_name,
                        "product": product,
                        "version": version,
                    }
                )

        hosts_summary.append(
            {
                "address": address,
                "hostname": hostname,
                "state": state,
                "ports": ports,
            }
        )

    return scan_type, num_services, hosts_summary


def print_summary(scan_type, num_services, hosts_summary):
    print("=" * 70)
    print("NMAP SCAN SUMMARY")
    print("=" * 70)
    print(f"Scan type: {scan_type}   |   Services checked: {num_services}")
    print()

    for host in hosts_summary:
        label = f"{host['address']}"
        if host["hostname"]:
            label += f" ({host['hostname']})"
        print(f"Host: {label}   Status: {host['state'].upper()}")
        print("-" * 70)

        if not host["ports"]:
            print("  No port data recorded for this host.\n")
            continue

        print(f"  {'PORT':<10}{'STATE':<10}{'SERVICE':<15}{'PRODUCT / VERSION'}")
        for p in host["ports"]:
            product_version = f"{p['product']} {p['version']}".strip()
            print(
                f"  {p['port']+'/'+p['protocol']:<10}{p['state']:<10}"
                f"{p['service']:<15}{product_version}"
            )
        print()

    open_count = sum(
        1 for h in hosts_summary for p in h["ports"] if p["state"] == "open"
    )
    print("=" * 70)
    print(f"TOTAL OPEN PORTS FOUND: {open_count}")
    print("=" * 70)


def main():
    if len(sys.argv) != 2:
        print("Usage: python3 nmap_report_parser.py <path_to_nmap_output.xml>")
        sys.exit(1)

    scan_type, num_services, hosts_summary = parse_nmap_xml(sys.argv[1])
    print_summary(scan_type, num_services, hosts_summary)


if __name__ == "__main__":
    main()
