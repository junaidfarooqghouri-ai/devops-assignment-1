**DevOps Assignment 1**

**Full Name:** Muhammad Junaid

**Roll Number:** 65377

**GitHub Repository:**\
[https://github.com/junaidfarooqghouri-ai/devops-assignment-1](https://github.com/junaidfarooqghouri-ai/devops-assignment-1)

**Partner Name:** Affan Iqbal

**My Pull Request to Partner:**\
[https://github.com/affaniqbal1357-hue/Devops-Assignment/pull/2](https://github.com/affaniqbal1357-hue/Devops-Assignment/pull/2)

**Partner's Pull Request to Me:**\
[https://github.com/affaniqbal1357-hue/Devops-Assignment/pull/3](https://github.com/affaniqbal1357-hue/Devops-Assignment/pull/3)

# DevOps Assignment 1

## Part 1

### Task 1
1. Release every 3 months in the traditional way that means changes pile up into a big, risky release; bugs are hard to trace and feedback is late but devops solve this issue by Small, frequent releases through an automated CI/CD pipeline
2. Ops blaming devs after the fail release as both teams hide their mistakes but devops sort it by putting these together since day one so they work together and be transparent about the mistakes and fixes 

### Task 2
1. Plan: GitHub Issues
2. Code: Git
3. Build: Docker
4. Test: pytest
5. Release: GitHub Actions
6. Deploy: Ansible
7. Operate: systemd (systemctl)
8. Monitor: journalctl

### Task 3
Culture
Shared ownership and no blame between Dev and Ops.

Automation
Automate builds,tests, deploys and infrastructure.

Lean
Work in small batches and limit work in progress.

Measurement 
Decide with data, not opinions.

Sharing
Share knowledge,tools and feedback openly.
### Task 4

1. Deployment frequency 
2. Lead time for changes
3. Change failure rate 
4. Time to restore service (MTTR)


Automated test that fails a push within minutes: Feedback, because the developer learns about the problem quickly
Blameless review after an outage: Continual learning, because the team improves from failure
Small daily releases: Flow, because work moves quickly to users in small batches


### Part 2

### Task 1
junaid@junaid-Latitude-E5470:~$ mkdir -p ~/assignment/linux/data/reports ~/assignment/linux/data/archive
junaid@junaid-Latitude-E5470:~$ ls -R ~/assignment/linux

### Output
/home/junaid/assignment/linux:
data

/home/junaid/assignment/linux/data:
archive  reports

/home/junaid/assignment/linux/data/archive:

/home/junaid/assignment/linux/data/reports:
 
### Explain

Mkdir -p create a directory while -p makes sure if a parent directory is missing it creates that too

### Task 2


report.txt is set to 640 so owner gets 6 [read and write] while Groups get 4 [Only read] and others get 0 means no access
run.sh gets 754 means owner get All access while groups get 5 [read and execute] and other got reading access

Screenshot in folder named Part2task2

![Part 2 Task 2 - Screenshot 1](screenshots/Part2/part2task2.png)


### Task 3

junaid@junaid-Latitude-E5470:~/assignment/linux$ printf 'INFO start\nERROR disk full\nINFO user login\nWARN slow response\nERROR timeout\nINFO user logout\nERROR disk full\nINFO backup done\nWARN memory high\nERROR timeout\nINFO restart\nERROR disk full\n' > server.log
junaid@junaid-Latitude-E5470:~/assignment/linux$ grep ERROR server.log | wc -l
5
junaid@junaid-Latitude-E5470:~/assignment/linux$ grep WARN server.log | wc -l
2
junaid@junaid-Latitude-E5470:~/assignment/linux$ grep ERROR server.log | grep disk
ERROR disk full
ERROR disk full
ERROR disk full

### Explain
grep search for the value while wc means word count

### Task 4 

### Explain
kill sends SIGTERM (15), which asks the process to stop. It can clean up first, so try this first.
kill -9 sends SIGKILL, which the kernel enforces immediately. There's no cleanup, so use it only when a process won't stop.

Screenshot in folder named part2task4

![Part 2 Task 4 - Screenshot 1](screenshots/Part2/Part2task4.png)


### Task 5

junaid@junaid-Latitude-E5470:~/assignment/linux$ whoami
junaid
junaid@junaid-Latitude-E5470:~/assignment/linux$ groups
junaid adm cdrom sudo dip plugdev users lpadmin lxd
junaid@junaid-Latitude-E5470:~/assignment/linux$ sudo apt update
[sudo: authenticate] Password:           
Get:1 http://security.ubuntu.com/ubuntu resolute-security InRelease [137 kB]
Hit:2 http://pk.archive.ubuntu.com/ubuntu resolute InRelease                                         
Hit:3 https://downloads.claude.ai/claude-desktop/apt/stable stable InRelease                         
Get:4 https://dl.google.com/linux/chrome-stable/deb stable InRelease [2,548 B]                       
Hit:5 http://pk.archive.ubuntu.com/ubuntu resolute-updates InRelease                        
Get:6 https://dl.google.com/linux/chrome-stable/deb stable/main amd64 Packages [1,406 B]
Hit:7 http://pk.archive.ubuntu.com/ubuntu resolute-backports InRelease          
Get:8 http://security.ubuntu.com/ubuntu resolute-security/main amd64 Packages [764 kB]
Get:9 http://security.ubuntu.com/ubuntu resolute-security/universe amd64 Packages [228 kB]
Fetched 1,133 kB in 6s (184 kB/s)                                     

### Explain

sudo gives admin power to one command only, so mistakes do less damage, and its use is logged. As root, every command has full power.

### Part 3

### Task 1

junaid@junaid-Latitude-E5470:~/devops-assignment-1$ git config user.name "Junaid Farooq"
junaid@junaid-Latitude-E5470:~/devops-assignment-1$ git config user.email "junaidfarooqghouri@gmail.com"
junaid@junaid-Latitude-E5470:~/devops-assignment-1$ git config user.name
Junaid Farooq
junaid@junaid-Latitude-E5470:~/devops-assignment-1$ git config user.email
junaidfarooqghouri@gmail.com

### Task 2

junaid@junaid-Latitude-E5470:~/devops-assignment-1$ echo "# DevOps Assignment 1" > README.md
junaid@junaid-Latitude-E5470:~/devops-assignment-1$ printf '*.log\ntmp/\n.env\n' > .gitignore
junaid@junaid-Latitude-E5470:~/devops-assignment-1$ touch server.log .env
junaid@junaid-Latitude-E5470:~/devops-assignment-1$ mkdir -p tmp && touch tmp/test.txt
junaid@junaid-Latitude-E5470:~/devops-assignment-1$ git status
On branch main

No commits yet

Untracked files:
  (use "git add <file>..." to include in what will be committed)
	.gitignore
	README.md
	answers.md
	screenshots/

nothing added to commit but untracked files present (use "git add" to track)

junaid@junaid-Latitude-E5470:~/devops-assignment-1$ git add README.md .gitignore answers.md
junaid@junaid-Latitude-E5470:~/devops-assignment-1$ git commit -m "Set up repository and add Part 1 answers"
[main (root-commit) 8be3dbf] Set up repository and add Part 1 answers
 3 files changed, 51 insertions(+)
 create mode 100644 .gitignore
 create mode 100644 README.md
 create mode 100644 answers.md


junaid@junaid-Latitude-E5470:~/devops-assignment-1$ git add answers.md screenshots
junaid@junaid-Latitude-E5470:~/devops-assignment-1$ git commit -m "Add Part 2 Linux answers and screenshots"
[main 9a1acac] Add Part 2 Linux answers and screenshots
 3 files changed, 76 insertions(+)
 create mode 100644 screenshots/Part2task4.png
 create mode 100644 screenshots/part2task2.png


### Task 3

junaid@junaid-Latitude-E5470:~/devops-assignment-1$ echo "My answers for DevOps Assignment 1." >> README.md
junaid@junaid-Latitude-E5470:~/devops-assignment-1$ git status
On branch main
Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
	modified:   README.md

no changes added to commit (use "git add" and/or "git commit -a")
junaid@junaid-Latitude-E5470:~/devops-assignment-1$ git add README.md
junaid@junaid-Latitude-E5470:~/devops-assignment-1$ git status
On branch main
Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
	modified:   README.md

junaid@junaid-Latitude-E5470:~/devops-assignment-1$ git commit -m "Add description to README"
[main ebbea86] Add description to README
 1 file changed, 1 insertion(+)
 

### Task 4 

junaid@junaid-Latitude-E5470:~/devops-assignment-1$ git remote -v
origin	git@github.com:junaidfarooqghouri-ai/devops-assignment-1.git (fetch)
origin	git@github.com:junaidfarooqghouri-ai/devops-assignment-1.git (push)

junaid@junaid-Latitude-E5470:~/devops-assignment-1$ git log --oneline
457a2fc (HEAD -> main, origin/main) Add Part 3 Git answers
ebbea86 Add description to README
9a1acac Add Part 2 Linux answers and screenshots
8be3dbf Set up repository and add Part 1 answers

![Part 3 Task 4 - Screenshot 1](screenshots/Part3/Part3TAsk4.png)



### Part 4

### Task 1

I created a new branch named add-notes from the main branch. I created a notes.md file and committed it. After that, I modified the file and made a second commit.

I switched back to the main branch, merged the add-notes branch into it, and deleted the feature branch after the successful merge.

Merge Type: Fast-forward Merge

The merge was a fast-forward merge because no additional commits were made on the main branch after the feature branch was created. Git moved the main branch pointer forward without creating a separate merge commit.

Screenshot of git log --oneline --graph in screenshots

![Part 4 Task 1 - Screenshot 1](screenshots/Part4/part4task1.png)


### Task 2

Task 2: Creating and Resolving a Merge Conflict

I created a file named greeting.txt on the main branch containing Hello from main and committed it.

I created two separate branches, branch-a and branch-b. In branch-a, I changed the greeting to Hello from A, while in branch-b, I changed it to Hello from B. Both changes were committed independently.

I merged branch-a into main successfully. However, when I merged branch-b into main, Git reported a merge conflict because both branches modified the same line differently.

Explanation of Conflict Markers:

<<<<<<< HEAD: Represents the beginning of the current branch's conflicting content.

=======: Separates the current branch's content from the incoming branch's content.

>>>>>>> branch-b: Represents the end of the incoming branch's conflicting content.

Git could not resolve the conflict automatically because both branches modified the same line with different values, and Git could not determine which value should be retained.


SCreenshots in the folder with part4task2 named.

![Part 4 Task 2 - Screenshot 1](screenshots/Part4/Part4task2%28MergeConflict%29.png)

![Part 4 Task 2 - Screenshot 2](screenshots/Part4/part4task2.png)



### TAsk3 

PR Url :

Partner Name: Affan Iqbal

Partner's GitHub Username: affaniqbal1357-hue

A. Contribution to Partner's Repository

I forked my partner's GitHub repository and cloned it to my local machine. I created a feature branch named add-junaid-tip and added a file named tips/junaid.md containing three DevOps best practices.

I committed the changes, pushed the feature branch to GitHub, and created a pull request targeting my partner's main branch. My partner reviewed the changes, provided feedback, and successfully merged the pull request.

B. Reviewing Partner's Pull Request

My partner forked my repository and created a branch named add-affan-tip. He added a file named tips/affan.md containing three DevOps best practices and submitted a pull request to my repository.

I reviewed the proposed changes and provided two review comments, including one line-specific comment. After reviewing the contribution, I approved and successfully merged the pull request into my main branch.

Pull Request Links

My pull request to Affan: https://github.com/affaniqbal1357-hue/Devops-Assignment/pull/2

Affan's pull request to me: https://github.com/affaniqbal1357-hue/Devops-Assignment/pull/3

Understanding

A fork allows developers to create an independent copy of another person's repository. A pull request allows developers to propose changes, receive feedback, and merge approved contributions into the original repository.

Code reviews help identify errors, improve code quality, maintain development standards, and encourage collaboration among team members.

Both pull requests were successfully reviewed, merged, and closed.

![Part 4 Task 3 - Screenshot 1](screenshots/Part4/Part4Task3.png)

![Part 4 Task 3 - Screenshot 2](screenshots/Part4/Part4Task3PR.png)

![Part 4 Task 3 - Screenshot 3](screenshots/Part4/Part4Task3PRExchange.png)

![Part 4 Task 3 - Screenshot 4](screenshots/Part4/Past4Task3Merged.png)

![Part 4 Task 3 - Screenshot 5](screenshots/Part4/part4task3.png)



### Task 4

Task 4: GitHub Issues

I created a GitHub Issue titled "Add Part 6 notes" in my repository and assigned the documentation label.

I updated the notes.md file with introductory notes about Bash scripting, system reporting, backups, health checks, and cron scheduling.

I committed the changes using the Closes #N keyword in the commit message and pushed the commit to the main branch.

GitHub automatically closed the referenced issue after receiving the commit.

Explanation:

GitHub Issues are used to track bugs, feature requests, documentation requirements, and development tasks. Closing keywords link commits with issues and automatically update their status when the changes reach the default branch.

Closed Issue Link: https://github.com/junaidfarooqghouri-ai/devops-assignment-1/issues/4

Commit Command: junaid@junaid-Latitude-E5470:~/devops-assignment-1$ git commit -m "Add Part 6 notes. Closes #4"
[main 4744b5f] Add Part 6 notes. Closes #4
 1 file changed, 8 insertions(+)

Terminal Output: 

junaid@junaid-Latitude-E5470:~/devops-assignment-1$ git push origin main
Enumerating objects: 5, done.
Counting objects: 100% (5/5), done.
Delta compression using up to 8 threads
Compressing objects: 100% (3/3), done.
Writing objects: 100% (3/3), 513 bytes | 513.00 KiB/s, done.
Total 3 (delta 1), reused 0 (delta 0), pack-reused 0 (from 0)
remote: Resolving deltas: 100% (1/1), completed with 1 local object.
To github.com:junaidfarooqghouri-ai/devops-assignment-1.git
   f69ea16..4744b5f  main -> main

![Part 4 Task 4 - Screenshot 1](screenshots/Part4/GitIssuesPart4Task4.png)

![Part 4 Task 4 - Screenshot 2](screenshots/Part4/TAsk4part4graph.png)



### Part 5: Services, Environment Variables and SSH

### Task 1: Apache2 Web Server Management

junaid@junaid-Latitude-E5470:~/devops-assignment-1$ sudo systemctl enable apache2
Synchronizing state of apache2.service with SysV service script with /usr/lib/systemd/systemd-sysv-install.
Executing: /usr/lib/systemd/systemd-sysv-install enable apache2
junaid@junaid-Latitude-E5470:~/devops-assignment-1$ sudo systemctl stop apache2
junaid@junaid-Latitude-E5470:~/devops-assignment-1$ systemctl status apache2 --no-pager
○ apache2.service - The Apache HTTP Server
     Loaded: loaded (/usr/lib/systemd/system/apache2.service; enabled; preset: enabled)
     Active: inactive (dead) since Sun 2026-12-06 20:07:24 PKT; 5s ago
   Duration: 48.072s
 Invocation: fcbb40e1376e4fee932e6df4701af83e
       Docs: https://httpd.apache.org/docs/2.4/
    Process: 27491 ExecStart=/usr/sbin/apachectl start (code=exited, status=0/SUCCESS)
    Process: 28605 ExecStop=/usr/sbin/apachectl graceful-stop (code=exited, status=0/SUCCESS)
   Main PID: 27491 (code=exited, status=0/SUCCESS)
     Status: "Total requests: 1; Idle/Busy workers 100/0;Requests/sec: 0.0256; Bytes served/sec:   8 B/sec"
   Mem peak: 9.6M
        CPU: 331ms

Difference Between systemctl start and systemctl enable

The systemctl start command starts a service immediately without changing its automatic startup configuration. The systemctl enable command configures a service to start automatically at system boot without necessarily starting it immediately.

Screenshots in FOlder /screenshots

![Part 5 Task 1 - Screenshot 1](screenshots/Part5/Part5Task1.png)

![Part 5 Task 1 - Screenshot 2](screenshots/Part5/Part5Task1Last.png)

![Part 5 Task 1 - Screenshot 3](screenshots/Part5/Part5task1.png)



### Task 2 : Environment Variables

The Export variable was exported in the original terminal session. An independently opened terminal does not inherit exported variables from that session.

![Part 5 Task 2 - Screenshot 1](screenshots/Part5/Part5Task2.png)

![Part 5 Task 2 - Screenshot 2](screenshots/Part5/Part5Task2Empty.png)



### Task 3 : 

Used SSH localhost as an alternative to my partner's machine because I was working on a single laptop. I generated a separate SSH key pair for this assignment to avoid interfering with my existing GitHub SSH configuration.

The ssh-copy-id command installs the public key in the destination machine's authorized_keys file. After installing the public key, I successfully established an SSH connection without entering my user account password.

The SSH_CONNECTION environment variable confirmed that the connection was established through SSH.

The SCP command securely transfers files between machines using SSH. I transferred the hello-from-junaid.txt file from my assignment repository to the destination user's home directory and verified its contents.

The authorized_keys file contains public keys that are permitted to authenticate with the SSH server. I verified that my assignment's public key was successfully installed in this file.

The public key can be shared with remote servers to establish secure authentication.

The private key must remain confidential and should never be shared. If an unauthorized person obtains an unprotected private key, they may impersonate its owner and gain unauthorized access to machines that trust the corresponding public key.

{All Screenshots in Folder)

![Part 5 Task 3 - Screenshot 1](screenshots/Part5/Task3Part5S1.png)

![Part 5 Task 3 - Screenshot 2](screenshots/Part5/Task3Part5S2.png)

![Part 5 Task 3 - Screenshot 3](screenshots/Part5/Part5Task3S3.png)

![Part 5 Task 3 - Screenshot 4](screenshots/Part5/Part5Task3S4.png)



### PART 6

### TASK 1

HOST=$(hostname)
TODAY=$(date +%Y-%m-%d)

echo "===== System Report ====="
echo "Hostname: $HOST"
echo "Date: $TODAY"
echo "Current User: $(whoami)"

echo "Disk Usage:"
df -h /


chmod +x scripts/sys_report.sh
ls -l scripts/sys_report.sh
./scripts/sys_report.sh


junaid@junaid-Latitude-E5470:~/devops-assignment-1$ ./scripts/sys_report.sh
===== System Report =====
Hostname: junaid-Latitude-E5470
Date: 2026-12-06
Current User: junaid
Disk Usage:
Filesystem      Size  Used Avail Use% Mounted on
/dev/sda2       365G   43G  304G  13% /

![Part 6 Task 1 - Screenshot 1](screenshots/Part6/p6t1-system-report.png)



### Task 2

#!/bin/bash

SOURCE="$HOME/assignment/linux"
DEST="$HOME/assignment/backups"
TIMESTAMP=$(date +%Y-%m-%d-%H%M)

if [ ! -d "$SOURCE" ]; then
    echo "ERROR: Source directory does not exist."
    exit 1
fi

mkdir -p "$DEST" || exit 1

BACKUP="$DEST/linux-$TIMESTAMP.tar.gz"

if tar -czf "$BACKUP" -C "$HOME/assignment" linux; then
    echo "Backup created successfully."
    echo "Backup location: $BACKUP"
else
    echo "ERROR: Backup failed."
    exit 1
fi

chmod +x scripts/backup_linux.sh
ls -l scripts/backup_linux.sh
./scripts/backup_linux.sh

Backup created successfully.
Backup location: /home/junaid/assignment/backups/linux-2026-12-06-2149.tar.gz

tar -tzf "$(ls -t ~/assignment/backups/linux-*.tar.gz | head -n 1)"
linux/
linux/data/
linux/data/reports/
linux/data/archive/
linux/report.txt
linux/server.log
linux/run.sh



mv ~/assignment/linux ~/assignment/linux_temp
./scripts/backup_linux.sh
echo $?

ERROR: Source directory does not exist.
1

![Part 6 Task 2 - Screenshot 1](screenshots/Part6/Part6Task2S1.png)

![Part 6 Task 2 - Screenshot 2](screenshots/Part6/Part6Task2S2.png)

![Part 6 Task 2 - Screenshot 3](screenshots/Part6/Part6Task2S3.png)




### Task 3

#!/bin/bash

URL="http://localhost"

STATUS=$(curl -s -o /dev/null -w "%{http_code}" --max-time 10 "$URL")

if [ "$STATUS" = "200" ]; then
    echo "OK"
    exit 0
else
    echo "FAIL: $STATUS"
    exit 1
fi


chmod +x scripts/site_check.sh




sudo systemctl start apache2
./scripts/site_check.sh

OK

sudo systemctl stop apache2
./scripts/site_check.sh

FAIL: 000

![Part 6 Task 3 - Screenshot 1](screenshots/Part6/Part6Task3.png)



### Task 6

*/2 * * * * /home/junaid/devops-assignment-1/scripts/site_check.sh >> /home/junaid/assignment/cron.log 2>&1 

junaid@junaid-Latitude-E5470:~/devops-assignment-1$ crontab -l
*/5 * * * * /home/junaid/devops/todo-api/backkup.sh >> /home/junaid/devops/cron.log 2>&
# 
# Each task to run has to be defined through a single line
# indicating with different fields when the task will be run
# and what command to run for the task
# 
# To define the time you can provide concrete values for
# minute (m), hour (h), day of month (dom), month (mon),
# and day of week (dow) or use '*' in these fields (for 'any').
# 
# Notice that tasks will be started based on the cron's system
# daemon's notion of time and timezones.
# 
# Output of the crontab jobs (including errors) is sent through
# email to the user the crontab file belongs to (unless redirected).
# 
# For example, you can run a backup of all your user accounts
# at 5 a.m every week with:
# 0 5 * * 1 tar -zcf /var/backups/home.tgz /home/
# 
# For more information see the manual pages of crontab(5) and cron(8)
# 
# m h  dom mon dow   command
*/2 * * * * /home/junaid/devops-assignment-1/scripts/site_check.sh >> /home/junaid/assignment/cron.log 2>&1


junaid@junaid-Latitude-E5470:~/devops-assignment-1$ tail -n 10 ~/assignment/cron.log
OK
junaid@junaid-Latitude-E5470:~/devops-assignment-1$ wc -l ~/assignment/cron.log
1 /home/junaid/assignment/cron.log


Cron is a Linux scheduling utility that automatically executes commands and scripts at specified intervals.

The expression */2 * * * * schedules the health check script to execute every two minutes.


Additional Cron Expressions

A. Every day at 14:30:

30 14 * * *

B. Every Monday to Friday at 06:00:

0 6 * * 1-5

![Part 6 Task 4 - Screenshot 1](screenshots/Part6/Part6Task4.png)

