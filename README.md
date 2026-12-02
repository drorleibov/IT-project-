# IT project
team members Dror Leibov and Ofir Gelbart
https://github.com/drorleibov/IT-project-
## What broke and how we handled it

### Homework 5

- During the first attempt to transfer the project to the course server, we encountered issues with the graphical SSH authentication window. We connected to the server directly using SSH and then successfully transferred the project using rsync.
- Before transferring the project, we noticed that collect.sh did not have execution permission. We added the required permission using chmod +x.
- Since collect.sh uses relative paths, we configured the cron command to enter the project directory before running the script. This prevents the data from being saved outside the project directory.
- The first Git commit on the course server failed because the Git username and email were not configured. We resolved this by configuring them using `git config`.
- The initial push to GitHub failed because the course server did not have an authorized SSH key. We generated a new SSH key, added the public key to GitHub as a deploy key with write access, and successfully pushed the changes.
