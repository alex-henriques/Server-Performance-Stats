# Server Performance Stats

A Bash script that shows basic performance stats for a Linux server.

This is my solution to the [Server Stats](https://roadmap.sh/projects/server-stats) project on roadmap.sh.

## What it shows

- Total CPU usage
- Memory usage (used vs free, with percentages)
- Disk usage (used vs free, with percentage)
- Top 5 processes by CPU usage
- Top 5 processes by memory usage

Extra stats:

- OS version
- Uptime
- Load average (1, 5 and 15 minutes)
- Logged-in users
- Failed login attempts

## Requirements

- A Linux system
- Bash
- Standard tools: `top`, `free`, `df`, `ps`, `awk`, `sed`, `grep`, `journalctl`

## How to use

1. Download the script:

   ```bash
   git clone https://github.com/alex-henriques/Server-Performance-Stats.git
   cd Server-Performance-Stats
   ```

2. Make it runnable:

   ```bash
   chmod +x server-stats.sh
   ```

3. Run it:

   ```bash
   ./server-stats.sh
   ```

## Example output

```
Total CPU usage
15.8%

Memory
Used: 4559 MB (72.2%)
Free: 186 MB (2.9%)

Disk Usage
Used: 85G (85%)
Free: 16G

Load average
1.22 1.22 1.05
```

## Notes

- Tested on Ubuntu.
- The failed login count reads the system journal. On some systems you may need to run the script with `sudo` to see it.
- A process can show more than 100% CPU on a multi core machine.

## What I learnt

- Writing a Bash script and making it executable
- Combining commands with pipes (`|`)
- Using `awk` and `sed` to pick out and format text
- Reading system stats from tools like `top`, `free`, `df` and `ps`
