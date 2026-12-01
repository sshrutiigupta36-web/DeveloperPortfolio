# Linux Command Outputs (CO1 — Lab 2)

## 1. File & Directory Management (Q2.1)
$ mkdir -p ~/cse103_lab/LAB2/project1/{src,docs} ~/cse103_lab/LAB2/project2
$ touch .hidden_config && ls -la
-rw-r--r-- 1 ShrutiGupta ShrutiGupta 0 .hidden_config

## 2. Text Processing (Q2.2 on students.txt)
$ grep -c 'CSE' students.txt
4
$ cut -d',' -f2 students.txt | sort | uniq -c | sort -rn
4 CSE
2 Cyber
2 AIML
$ awk -F',' '{sum+=$3; count++} END {print "Average:", sum/count}' students.txt
Average: 78
$ grep 'CSE' students.txt | sort -t',' -k3 -rn | head -1
Carol, CSE, 91

## 3. Process Monitoring & Permissions (Q2.3)
$ sleep 120 & && jobs
[1]+ Running sleep 120 &
$ chmod 755 perm_test.sh && ls -la perm_test.sh
-rwxr-xr-x 1 ShrutiGupta ShrutiGupta 0 perm_test.sh
$ chmod 444 perm_test.sh && ls -la perm_test.sh
-r--r--r-- 1 ShrutiGupta ShrutiGupta 0 perm_test.sh
