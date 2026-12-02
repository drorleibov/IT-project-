# IT project
team members Dror Leibov and Ofir Gelbart
https://github.com/drorleibov/IT-project-
## What broke and how we handled it

### Homework 5

- During the first attempt to transfer the project to the course server, we encountered issues with the graphical SSH authentication window. We connected to the server directly using SSH and then successfully transferred the project using rsync.
- Before transferring the project, we noticed that collect.sh did not have execution permission. We added the required permission using chmod +x.
- Since collect.sh uses relative paths, we configured the cron command to enter the project directory before running the script. This prevents the data from being saved outside the project directory.
