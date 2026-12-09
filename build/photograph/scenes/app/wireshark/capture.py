#!/usr/bin/env python3
"""Writes the Wireshark scene's capture: a small, fixed pcap that sets off several
coloring rules. The same bytes on every run: fixed addresses, fixed times, no
randomness. Usage: capture.py <out.pcap>"""
import struct
import sys

CLIENT_MAC, SERVER_MAC, ROUTER_MAC = bytes.fromhex("02005e10000a"), bytes.fromhex("02005e100014"), bytes.fromhex("02005e100001")
BROADCAST, STP_MAC = b"\xff" * 6, bytes.fromhex("0180c2000000")
CLIENT, SERVER, ROUTER, DNS = (10, 0, 0, 10), (10, 0, 0, 20), (10, 0, 0, 1), (10, 0, 0, 53)
START = 1780304460  # 2026-06-01 09:01:00 UTC


def checksum(data):
    if len(data) % 2:
        data += b"\0"
    total = sum(struct.unpack(f"!{len(data) // 2}H", data))
    while total >> 16:
        total = (total & 0xFFFF) + (total >> 16)
    return ~total & 0xFFFF


def ether(dst, src, kind, payload):
    return dst + src + struct.pack("!H", kind) + payload


def ipv4(src, dst, proto, payload, ident, ttl=64):
    header = struct.pack("!BBHHHBBH4B4B", 0x45, 0, 20 + len(payload), ident, 0x4000, ttl, proto, 0, *src, *dst)
    return header[:10] + struct.pack("!H", checksum(header)) + header[12:] + payload


def pseudo(src, dst, proto, length):
    return struct.pack("!4B4BBBH", *src, *dst, 0, proto, length)


def udp(src, dst, sport, dport, data):
    segment = struct.pack("!HHHH", sport, dport, 8 + len(data), 0) + data
    sum_ = checksum(pseudo(src, dst, 17, len(segment)) + segment) or 0xFFFF
    return segment[:6] + struct.pack("!H", sum_) + segment[8:]


SYN, ACK, PSH, FIN, RST = 0x02, 0x10, 0x08, 0x01, 0x04


def tcp(src, dst, sport, dport, seq, ack, flags, data=b"", bad=False):
    segment = struct.pack("!HHIIBBHHH", sport, dport, seq, ack, 5 << 4, flags, 64240, 0, 0) + data
    sum_ = checksum(pseudo(src, dst, 6, len(segment)) + segment)
    if bad:
        sum_ ^= 0x5A5A
    return segment[:16] + struct.pack("!H", sum_) + segment[18:]


def icmp(kind, code, rest, data):
    message = struct.pack("!BBH", kind, code, 0) + rest + data
    return message[:2] + struct.pack("!H", checksum(message)) + message[4:]


def arp(op, smac, sip, tmac, tip):
    return struct.pack("!HHBBH", 1, 0x0800, 6, 4, op) + smac + bytes(sip) + tmac + bytes(tip)


def dns_name(name):
    return b"".join(bytes([len(p)]) + p.encode() for p in name.split(".")) + b"\0"


def dns(ident, name, answer=None):
    flags, ancount = (0x8180, 1) if answer else (0x0100, 0)
    body = struct.pack("!HHHHHH", ident, flags, 1, ancount, 0, 0) + dns_name(name) + struct.pack("!HH", 1, 1)
    if answer:
        body += struct.pack("!HHHIH", 0xC00C, 1, 1, 300, 4) + bytes(answer)
    return body


def nbns(ident, name):
    encoded = b"".join(bytes([0x41 + (c >> 4), 0x41 + (c & 0xF)]) for c in name.ljust(15).encode() + b"\0")
    return struct.pack("!HHHHHH", ident, 0x0110, 1, 0, 0, 0) + b"\x20" + encoded + b"\0" + struct.pack("!HH", 0x20, 1)


def stp_config():
    bpdu = struct.pack("!HBB", 0, 0, 0) + bytes([0]) + struct.pack("!H", 0x8000) + ROUTER_MAC
    bpdu += struct.pack("!I", 0) + struct.pack("!H", 0x8000) + ROUTER_MAC + struct.pack("!HHHHH", 0x8001, 0, 20 << 8, 2 << 8, 15 << 8)
    llc = b"\x42\x42\x03" + bpdu
    return STP_MAC + ROUTER_MAC + struct.pack("!H", len(llc)) + llc


def frames():
    c2s = lambda p, i: ether(SERVER_MAC, CLIENT_MAC, 0x0800, ipv4(CLIENT, SERVER, 6, p, i))
    s2c = lambda p, i: ether(CLIENT_MAC, SERVER_MAC, 0x0800, ipv4(SERVER, CLIENT, 6, p, i))
    get = b"GET /hearth/logbook.txt HTTP/1.1\r\nHost: 10.0.0.20\r\nUser-Agent: inglenook\r\n\r\n"
    body = b"Logs stacked by the stove.\n"
    ok = b"HTTP/1.1 200 OK\r\nContent-Type: text/plain\r\nContent-Length: %d\r\n\r\n" % len(body) + body
    ssh = b"SSH-2.0-OpenSSH_9.6\r\n"
    yield ether(BROADCAST, CLIENT_MAC, 0x0806, arp(1, CLIENT_MAC, CLIENT, bytes(6), ROUTER))
    yield ether(CLIENT_MAC, ROUTER_MAC, 0x0806, arp(2, ROUTER_MAC, ROUTER, CLIENT_MAC, CLIENT))
    yield ether(ROUTER_MAC, CLIENT_MAC, 0x0800, ipv4(CLIENT, DNS, 17, udp(CLIENT, DNS, 50110, 53, dns(0x1A2B, "hearth.lan")), 101))
    yield ether(CLIENT_MAC, ROUTER_MAC, 0x0800, ipv4(DNS, CLIENT, 17, udp(DNS, CLIENT, 53, 50110, dns(0x1A2B, "hearth.lan", SERVER)), 201))
    # A shell session on port 22: handshake, banner, a retransmitted banner, close.
    yield c2s(tcp(CLIENT, SERVER, 41022, 22, 1000, 0, SYN), 102)
    yield s2c(tcp(SERVER, CLIENT, 22, 41022, 5000, 1001, SYN | ACK), 202)
    yield c2s(tcp(CLIENT, SERVER, 41022, 22, 1001, 5001, ACK), 103)
    yield s2c(tcp(SERVER, CLIENT, 22, 41022, 5001, 1001, PSH | ACK, ssh), 203)
    yield s2c(tcp(SERVER, CLIENT, 22, 41022, 5001, 1001, PSH | ACK, ssh), 204)
    yield c2s(tcp(CLIENT, SERVER, 41022, 22, 1001, 5001 + len(ssh), ACK), 104)
    # A web request on port 80, with one segment whose checksum is wrong.
    yield c2s(tcp(CLIENT, SERVER, 41030, 80, 7000, 0, SYN), 105)
    yield s2c(tcp(SERVER, CLIENT, 80, 41030, 9000, 7001, SYN | ACK), 205)
    yield c2s(tcp(CLIENT, SERVER, 41030, 80, 7001, 9001, ACK), 106)
    yield c2s(tcp(CLIENT, SERVER, 41030, 80, 7001, 9001, PSH | ACK, get), 107)
    yield s2c(tcp(SERVER, CLIENT, 80, 41030, 9001, 7001 + len(get), PSH | ACK, ok), 206)
    yield c2s(tcp(CLIENT, SERVER, 41030, 80, 7001 + len(get), 9001 + len(ok), ACK, bad=True), 108)
    yield c2s(tcp(CLIENT, SERVER, 41022, 22, 1001, 5001 + len(ssh), FIN | ACK), 109)
    # A ping, and a port nobody listens on.
    ping = struct.pack("!HH", 0x0042, 1)
    yield ether(ROUTER_MAC, CLIENT_MAC, 0x0800, ipv4(CLIENT, ROUTER, 1, icmp(8, 0, ping, b"inglenook-ping--"), 110))
    yield ether(CLIENT_MAC, ROUTER_MAC, 0x0800, ipv4(ROUTER, CLIENT, 1, icmp(0, 0, ping, b"inglenook-ping--"), 301))
    probe = ipv4(CLIENT, ROUTER, 17, udp(CLIENT, ROUTER, 50200, 9, b"knock"), 111)
    yield ether(ROUTER_MAC, CLIENT_MAC, 0x0800, probe)
    yield ether(CLIENT_MAC, ROUTER_MAC, 0x0800, ipv4(ROUTER, CLIENT, 1, icmp(3, 3, bytes(4), probe[:28]), 302))
    yield ether(BROADCAST, CLIENT_MAC, 0x0800, ipv4(CLIENT, (10, 0, 0, 255), 17, udp(CLIENT, (10, 0, 0, 255), 137, 137, nbns(0x7C01, "LIBRARY")), 112))
    yield stp_config()


def main(out):
    with open(out, "wb") as f:
        f.write(struct.pack("<IHHiIII", 0xA1B2C3D4, 2, 4, 0, 0, 65535, 1))
        for n, frame in enumerate(frames()):
            t = START + n * 0.137
            sec, usec = int(t), round((t - int(t)) * 1e6)
            f.write(struct.pack("<IIII", sec, usec, len(frame), len(frame)) + frame)


if __name__ == "__main__":
    main(sys.argv[1])
