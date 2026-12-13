# Linux Command Lab

A small hands-on project where I practise the **basic Linux commands** I learned and use them on a real
mini task: handling and analysing a sales data file from the terminal, with no Excel or Python.

**Author:** Janhavi Amberkar | MCA, FAMT Ratnagiri
**Learned from:** "Linux For DevOps In One Shot" (TrainWithShubham, Hindi)
**Environment:** Ubuntu (Linux terminal / WSL / Docker / VM), Bash

## What this project does
1. Creates a workspace and works with files and folders.
2. Analyses `data/sales.csv` (25 sample orders) to count, filter, sort and total sales.
3. Shows file permissions and runs a shell script.
4. Checks system information (disk, memory, processes).
5. Finds files and makes a compressed backup (tar), with a cron example.
6. Tries basic networking commands.

## Project structure
```
linux-command-lab/
|-- README.md
|-- run_all.sh              # runs every task and saves the output
|-- data/sales.csv          # sample sales data (order_id, date, region, product, quantity, price)
|-- scripts/
|   |-- 01_navigation.sh
|   |-- 02_data_analysis.sh
|   |-- 03_permissions.sh
|   |-- 04_system_info.sh
|   |-- 05_backup.sh
|   `-- 06_network.sh
`-- outputs/                # results are saved here
```

## How to run
```bash
cd linux-command-lab
chmod +x run_all.sh scripts/*.sh
./run_all.sh                       # run everything
bash scripts/02_data_analysis.sh   # or run one task
```

## Commands used
| Task | Command | What it does |
|---|---|---|
| Navigation | `pwd` | Shows the current folder |
| | `ls`, `ls -l`, `ls -R` | Lists files (details / inside folders) |
| | `cd` | Changes folder |
| | `mkdir -p` | Makes folders (and parents) |
| Files | `touch` | Creates an empty file |
| | `echo "text" > file`, `>>` | Writes / adds text to a file |
| | `cat` | Shows a file |
| | `cp`, `mv`, `rm` | Copy, move or rename, delete |
| Reading data | `head`, `tail` | First or last lines |
| | `wc -l` | Counts lines |
| | `cut -d, -f3` | Takes one column from a CSV |
| | `sort`, `sort -n -r` | Sorts text or numbers |
| | `uniq -c` | Counts repeated lines |
| | `grep`, `grep -c` | Searches / counts matching lines |
| | `awk` | Calculates totals and groups data |
| | `sed 's/a/b/'` | Replaces text |
| | pipe `\|` and `>` | Joins commands, saves output |
| Permissions | `chmod +x`, `chmod 600` | Changes who can read, write, run |
| | `whoami`, `id` | Shows the current user |
| System | `uname -a`, `hostname`, `date`, `uptime` | System details |
| | `df -h`, `du -sh`, `free -h` | Disk and memory |
| | `ps aux`, `top` | Running processes |
| | `history` | Previous commands |
| Find and backup | `find . -name "*.csv"` | Finds files by name |
| | `tar -czf`, `tar -tzf` | Compresses a backup, lists it |
| | `crontab -e` | Schedules a command (example in task 5) |
| Network | `ping`, `curl -I`, `wget`, `hostname -I` | Checks connection and downloads |

## Result of the analysis (from `02_data_analysis.sh`)
```
Total revenue: Rs. 1067600

Region     Revenue (Rs.)
Mumbai     241900
Nagpur     126200
Pune       526000
Ratnagiri  173500
```
Key commands behind it:
```bash
tail -n +2 data/sales.csv | cut -d, -f3 | sort | uniq -c            # orders per region
awk -F, 'NR>1 {sum += $5*$6} END {print sum}' data/sales.csv        # total revenue
awk -F, 'NR>1 {r[$3] += $5*$6} END {for (k in r) print k, r[k]}' data/sales.csv | sort
```

## Screenshots
Add your own terminal screenshots here after you run the project:
- `screenshots/task1_files.png`
- `screenshots/task2_analysis.png`
- `screenshots/task3_permissions.png`

## Also learned (theory, from the course)
Users and groups, file transfer with `scp`, networking commands, and `grep`, `find`, `sed`, `awk`.
The course also covers LVM (volume management), which I understand at a basic level.

## What I learned
- How to move around Linux and manage files from the terminal.
- How to use pipes to combine small commands into a data analysis.
- How file permissions work and why scripts need `chmod +x`.
- How to back up data with `tar` and schedule it with `cron`.
- This helps my data analyst work: quick checks on CSV files and log files without opening any tool.

## Screenshots (run on Ubuntu, WSL2)
| Task | Screenshot |
|---|---|
| 1. Navigation and files | ![](screenshots/01_navigation.png) |
| 2. Data analysis with grep, awk, sort | ![](screenshots/02_data_analysis.png) |
| 3. Permissions | ![](screenshots/03_permissions.png) |
| 4. System info | ![](screenshots/04_system_info.png) |
| 5. find, tar backup, cron | ![](screenshots/05_backup.png) |
| 6. Networking | ![](screenshots/06_network.png) |
