#!/bin/bash

# add /home/user to repositorygit
git add .

# commit 
git commit -m "START user.save after first graphical login"

# rename master -> main
git branch -m main

# connect repository to remote repository
git remote add origin http://git01/user.save.git

# push to remote
git push -u origin main
