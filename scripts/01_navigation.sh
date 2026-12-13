#!/bin/bash
# Task 1: files and folders (navigation, create, copy, move, delete)
echo "=== pwd : where am I? ==="; pwd
echo "=== ls -l data : list files with details ==="; ls -l data
echo "=== mkdir -p workspace/{notes,temp} : make folders ==="; mkdir -p workspace/{notes,temp}
echo "=== touch : create empty file ==="; touch workspace/notes/todo.txt
echo "=== echo and > : write text to a file ==="; echo "Learn Linux commands" > workspace/notes/todo.txt
echo "=== echo and >> : add a line ==="; echo "Build a Linux project" >> workspace/notes/todo.txt
echo "=== cat : show file ==="; cat workspace/notes/todo.txt
echo "=== cp : copy file ==="; cp workspace/notes/todo.txt workspace/temp/todo_copy.txt
echo "=== mv : rename/move file ==="; mv workspace/temp/todo_copy.txt workspace/temp/todo_old.txt
echo "=== ls workspace/temp ==="; ls workspace/temp
echo "=== rm : delete file ==="; rm workspace/temp/todo_old.txt
echo "=== ls -R workspace : list everything inside ==="; ls -R workspace
