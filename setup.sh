sudo userdel gemstone
sudo rm -rf /home/gemstone
sudo userdel icecream
sudo rm -rf /home/icecream
sudo userdel bowl
sudo rm -rf /home/bowl

sudo useradd -m -s /bin/bash gemstone
sudo useradd -m -s /bin/bash icecream
sudo useradd -m -s /bin/bash bowl

sudo mkdir /home/gemstone/homework
sudo mkdir /home/gemstone/project
sudo mkdir /home/bowl/homework
sudo mkdir /home/bowl/project
sudo mkdir /home/icecream/homework
sudo mkdir /home/icecream/project

sudo echo “My Answers” > /home/gemstone/homework/homework1
sudo ln “/home/gemstone/homework/homework1” “/home/icecream/homework/homework1”
sudo ln -s /home/gemstone/homework/homework1/home/bowl/homework/homework1"
