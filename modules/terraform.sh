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

echo -e "${CYAN}		Terraform automation v1.0	           ${NC}"
echo ""
echo " ====================================================================="

echo ""

echo -e "${YELLOW}1.${NC} Create One EC2 Instance "
echo -e "${YELLOW}2.${NC} Create Multiple EC2 Instance "
echo -e "${YELLOW}3.${NC} Create a VPC "
echo -e "${YELLOW}4.${NC} Create an S3 Bucket "
echo -e "${YELLOW}5.${NC} Generate complete Infrastructure "
echo -e "${YELLOW}6.${NC} Back to main menu "

echo ""

read -p " Please Choose one option to proceed : " ans

echo ""


if [ "$ans" = "1" ]; then


	bash templates/terraform/ec2.sh


elif [ "$ans" = "2" ]; then


        bash templates/terraform/multi-ec2.sh


elif [ "$ans" = "3" ]; then


        bash templates/terraform/vpc.sh


elif [ "$ans" = "4" ]; then


        bash templates/terraform/s3.sh


elif [ "$ans" = "5" ]; then


        bash templates/terraform/terra-infra.sh


elif [ "$ans" = "6" ]; then


        bash devpilot.sh



else 

	echo -e "${RED} Please choose correct option to proceed ! ${NC}"
	bash modules/terraform.sh	

fi




