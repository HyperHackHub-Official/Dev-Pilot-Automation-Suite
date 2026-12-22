#!/bin/bash

###############################################################################
# COLORS
###############################################################################

BLACK='\033[0;30m'
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
WHITE='\033[1;37m'

NC='\033[0m'        # No Color





echo " ==================================================================== "
echo ""

echo -e "${CYAN}                One EC2 Generator v1.0                  ${NC}"
echo ""
echo " ====================================================================="

echo ""

echo -e "${YELLOW}1.${NC} Ubuntu "
echo -e "${YELLOW}2.${NC} Amazon Linux "

echo ""

read -p " Please choose one option to proceed : " os

if [ "$os" = "1" ]; then
	
	ubuntu(){
	 sudo wget -O - https://apt.releases.hashicorp.com/gpg | sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(grep -oP '(?<=UBUNTU_CODENAME=).*' /etc/os-release || lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list
sudo apt update && sudo apt install terraform 
}

	if ! ubuntu; then
		echo ""		
		echo -e "${RED} Caution : Installation not completed ! ${NC}"
		echo ""
		bash templates/terraform/ec2.sh
		exit 1
	fi

elif [ "$os" = "2" ]; then 
	
	amazon(){

 	sudo yum install -y yum-utils shadow-utils
sudo yum-config-manager --add-repo https://rpm.releases.hashicorp.com/AmazonLinux/hashicorp.repo
sudo yum install terraform

}

 if ! amazon; then
                echo ""
                echo -e "${RED} Caution : Installation not completed ! ${NC}"
                echo ""
		bash templates/terraform/ec2.sh
                exit 1
        fi


else 
	echo " Please Choose correct option to proceed ! "
	exit 1 
fi

echo " This should not work if the above code not worked ."


