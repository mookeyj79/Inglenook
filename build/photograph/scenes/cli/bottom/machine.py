# The machine bottom watches in the CLI/TUI scene (see stage.sh): a small, fixed /proc
# and /sys that proot lays over the real ones, so every take shows the same numbers.
# /proc/stat and each process's stat file are FIFOs: every read gets the next sample,
# and every sample adds the same ticks as the last. bottom works its percentages out
# from the change between two of its own reads, so each one is the same on every
# update, whatever the timing, and every graph line is flat. Once the oldest sample
# has left the graph's time window the screen holds still.
# Usage: python3 machine.py <dir> <uid>. Builds <dir>/proc, <dir>/sys and
# <dir>/passwd, touches <dir>/ready, then serves the FIFOs until killed.
import glob, os, sys, threading, time

root = os.path.abspath(sys.argv[1])
uid = int(sys.argv[2])
proc, sysfs = os.path.join(root, 'proc'), os.path.join(root, 'sys')
CORES = 4                   # btm is held to four real CPUs too (stage.sh)
TICKS = 100                 # clock ticks each core adds per read
BUSY = [62, 41, 27, 15]     # of those, the ticks each core spends working


def put(path, text):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, 'w') as f:
        f.write(text)


def fifo(path):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    os.mkfifo(path)


def stat(n):
    cores = []
    for c in range(CORES):
        b = BUSY[c] * n
        user, system = b * 3 // 4, b - b * 3 // 4
        cores.append((user, 0, system, TICKS * n - b, 0, 0, 0, 0, 0, 0))
    total = [sum(col) for col in zip(*cores)]
    lines = ['cpu  ' + ' '.join(map(str, total))]
    lines += ['cpu%d %s' % (c, ' '.join(map(str, t))) for c, t in enumerate(cores)]
    lines += ['intr 0', 'ctxt 0', 'btime 1763700000', 'processes 4242', 'procs_running 2', 'procs_blocked 0', '']
    return '\n'.join(lines)


# pid, ppid, name, command line, threads, resident MiB, ticks per read (each one distinct,
# so the process list sorts the same way every time)
PROCS = [
    (1, 0, 'systemd', '/sbin/init splash', 1, 13, 1),
    (733, 1, 'NetworkManager', '/usr/sbin/NetworkManager --no-daemon', 3, 19, 2),
    (902, 1, 'Xorg', '/usr/lib/xorg/Xorg :0 -seat seat0 -nolisten tcp', 4, 96, 14),
    (1184, 1, 'cinnamon', 'cinnamon --replace', 12, 318, 11),
    (1420, 1184, 'gnome-terminal-', '/usr/libexec/gnome-terminal-server', 5, 61, 5),
    (1437, 1420, 'bash', 'bash', 1, 5, 3),
    (2051, 1437, 'pwsh', 'pwsh build/check.ps1', 18, 212, 52),
    (2210, 1184, 'firefox', '/usr/lib/firefox/firefox', 64, 742, 23),
    (2265, 2210, 'Isolated Web Co', '/usr/lib/firefox/firefox -contentproc -isForBrowser', 27, 288, 17),
    (2390, 1184, 'code', '/usr/share/code/code .', 34, 405, 8),
    (2502, 1437, 'btm', 'btm', 1, 9, 4),
]


def pid_stat(pid, ppid, name, threads, rss_mib, used):
    pages = rss_mib * 256
    return ('%d (%s) S %d %d %d 34816 %d 4194304 0 0 0 0 %d %d 0 0 20 0 %d 0 %d %d %d '
            '18446744073709551615 1 1 0 0 0 0 0 0 0 0 0 0 17 0 0 0 0 0 0\n'
            % (pid, name, ppid, pid, pid, pid, used * 3 // 4, used - used * 3 // 4,
               threads, 2000 + pid, pages * 4096 * 3, pages))


def build():
    put(os.path.join(proc, 'uptime'), '273851.40 1063112.25\n')
    put(os.path.join(proc, 'loadavg'), '1.18 0.94 0.71 2/412 2502\n')
    put(os.path.join(proc, 'meminfo'), ''.join('%-16s%8d kB\n' % kv for kv in [
        ('MemTotal:', 16303428), ('MemFree:', 5124360), ('MemAvailable:', 10288832),
        ('Buffers:', 412776), ('Cached:', 4670216), ('SwapCached:', 0), ('Shmem:', 352120),
        ('SReclaimable:', 301544), ('SwapTotal:', 4194300), ('SwapFree:', 3108220)]))
    put(os.path.join(proc, 'cpuinfo'), ''.join(
        'processor\t: %d\nvendor_id\t: GenuineIntel\nmodel name\t: Hearth 4-core\n'
        'cpu MHz\t\t: 2400.000\nphysical id\t: 0\ncore id\t\t: %d\ncpu cores\t: %d\n\n' % (c, c, CORES)
        for c in range(CORES)))
    fifo(os.path.join(proc, 'stat'))
    for pid, ppid, name, cmd, threads, rss, _ in PROCS:
        d = os.path.join(proc, str(pid))
        put(os.path.join(d, 'comm'), name + '\n')
        put(os.path.join(d, 'cmdline'), '\0'.join(cmd.split(' ')) + '\0')
        put(os.path.join(d, 'status'), 'Name:\t%s\nState:\tS (sleeping)\nPid:\t%d\nPPid:\t%d\nUid:\t%d\t%d\t%d\t%d\nVmSwap:\t0 kB\n'
            % (name, pid, ppid, uid, uid, uid, uid))
        put(os.path.join(d, 'statm'), '%d %d 0 0 0 0 0\n' % (rss * 768, rss * 256))
        fifo(os.path.join(d, 'stat'))
    cpu = os.path.join(sysfs, 'devices', 'system', 'cpu')
    put(os.path.join(cpu, 'online'), '0-%d\n' % (CORES - 1))
    put(os.path.join(cpu, 'possible'), '0-%d\n' % (CORES - 1))
    for c in range(CORES):
        put(os.path.join(cpu, 'cpu%d' % c, 'cpufreq', 'scaling_cur_freq'), '2400000\n')
        put(os.path.join(cpu, 'cpufreq', 'policy%d' % c, 'scaling_cur_freq'), '2400000\n')
    hw = os.path.join(sysfs, 'class', 'hwmon', 'hwmon0')
    put(os.path.join(hw, 'name'), 'coretemp\n')
    temps = [('Package id 0', 54)] + [('Core %d' % c, t) for c, t in enumerate([52, 55, 51, 53])]
    for i, (label, temp) in enumerate(temps, 1):
        put(os.path.join(hw, 'temp%d_label' % i), label + '\n')
        put(os.path.join(hw, 'temp%d_input' % i), '%d000\n' % temp)
        put(os.path.join(hw, 'temp%d_max' % i), '84000\n')
        put(os.path.join(hw, 'temp%d_crit' % i), '100000\n')
    for iface in ('lo', 'eth0'):
        n = os.path.join(sysfs, 'class', 'net', iface)
        put(os.path.join(n, 'operstate'), 'up\n')
        put(os.path.join(n, 'mtu'), '1500\n')
        for s in ('rx_bytes', 'tx_bytes', 'rx_packets', 'tx_packets', 'rx_errors', 'tx_errors'):
            put(os.path.join(n, 'statistics', s), '0\n')
    put(os.path.join(root, 'passwd'), 'root:x:0:0:root:/root:/bin/bash\nhearth:x:%d:%d:Hearth:/home/hearth:/bin/bash\n' % (uid, uid))


reader = None


def held(path):
    # True while btm still has the FIFO open: it has not finished reading.
    global reader
    if reader is None:
        for comm in glob.glob('/proc/[0-9]*/comm'):
            try:
                with open(comm) as f:
                    if f.read().strip() == 'btm':
                        reader = os.path.dirname(comm)
                        break
            except OSError:
                pass
        if reader is None:
            return False
    try:
        fds = os.listdir(reader + '/fd')
    except OSError:
        return False
    for fd in fds:
        try:
            if os.readlink(reader + '/fd/' + fd) == path:
                return True
        except OSError:
            pass
    return False


def serve(path, sample):
    # One sample per read: the next waits until btm has closed this one.
    n = 0
    while True:
        fd = os.open(path, os.O_WRONLY)  # waits for btm to open it
        n += 1
        data = sample(n).encode()
        try:
            while data:
                data = data[os.write(fd, data):]
        except BrokenPipeError:
            pass
        os.close(fd)
        time.sleep(0.02)
        while held(path):
            time.sleep(0.01)


build()
open(os.path.join(root, 'ready'), 'w').close()
jobs = [(os.path.join(proc, 'stat'), stat)]
for pid, ppid, name, _, threads, rss, step in PROCS:
    jobs.append((os.path.join(proc, str(pid), 'stat'),
                 lambda n, a=(pid, ppid, name, threads, rss), s=step: pid_stat(*a, s * n)))
threads = [threading.Thread(target=serve, args=job, daemon=True) for job in jobs]
for t in threads:
    t.start()
for t in threads:
    t.join()
