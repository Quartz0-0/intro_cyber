# delete users from home directory, remove files and directories, and then recreate users with their home directories and subdirectories
sudo userdel gemstone
sudo rm -rf /home/gemstone
sudo userdel icecream
sudo rm -rf /home/icecream
sudo userdel bowl
sudo rm -rf /home/bowl
echo "Users and their home directories have been deleted."
# create users and their home directories

sudo useradd -m -s /bin/bash gemstone
sudo useradd -m -s /bin/bash icecream
sudo useradd -m -s /bin/bash bowl
echo "Users have been created with their home directories." 
# create homework and projects directories for each user

sudo mkdir /home/gemstone/homework
sudo mkdir /home/gemstone/projects
sudo mkdir /home/icecream/homework
sudo mkdir /home/icecream/projects
sudo mkdir /home/bowl/homework
sudo mkdir /home/bowl/projects
sudo mkdir /home/icecream/homework
sudo mkdir /home/icecream/projects
echo "Homework and projects directories have been created for each user."
# create homework1 file for gemstone and link it to icecream and bowl 

sudo touch /home/gemstone/homework/homework1
echo "Homework1 file has been created for gemstone."
# create a symbolic link to the homework1 file in the icecream and bowl directories

sudo echo "My Answers" > /home/gemstone/homework/homework1
# create a hard link to the homework1 file in the icecream directory
echo "My Answers" > /home/gemstone/homework/homework1

sudo ln /home/gemstone/homework/homework1 /home/icecream/homework/homework1
echo "Hard link to homework1 file has been created in the icecream directory."
# create a symbolic link to the homework1 file in the bowl directory

sudo ln -s /home/gemstone/homework/homework1 /home/bowl/homework/homework1
echo "Symbolic link to homework1 file has been created in the bowl directory."
# check.sh 
echo Checking is being performed to verify the existence of directories, files, and links.
sudo cat /home/gemstone/homework/homework1 
sudo cat /home/icecream/homework/homework1
sudo cat /home/bowl/homework/homework1
