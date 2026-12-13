#!/bin/bash
# Task 3: file permissions
mkdir -p workspace
echo 'echo "Hello from my script"' > workspace/hello.sh
echo "=== ls -l : before chmod (no execute permission) ==="; ls -l workspace/hello.sh
echo "=== chmod +x : give execute permission ==="; chmod +x workspace/hello.sh
ls -l workspace/hello.sh
echo "=== run the script ==="; ./workspace/hello.sh
echo "=== chmod 600 : only owner can read/write ==="; chmod 600 workspace/hello.sh; ls -l workspace/hello.sh
echo "=== whoami and id : current user ==="; whoami; id
