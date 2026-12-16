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

echo "--------------------------------------------"
echo ""
echo -e " ${YELLOW} 	    LINUX AUTOMATION ${NC}"
echo ""
echo "--------------------------------------------"
echo ""

echo -e " ${YELLOW}1.${NC} Move or Copy Files "
echo -e " ${YELLOW}2.${NC} Manage Packages "
echo -e " ${YELLOW}3.${NC} Manage Services "
echo -e " ${YELLOW}4.${NC} Processes & Resources "
echo -e " ${YELLOW}5.${NC} Manage Permissions "
echo -e " ${YELLOW}6.${NC} Back to main menu "
echo ""

read -p " Please Choose one option to proceed : " ans

echo ""


if [ "$ans" = 1 ]; then 		

	    

	if !  bash templates/linux/cp_mv.sh 2>/dev/null; then
		#clear
		echo ""
		echo -e " ${RED} Caution : cp_mv.sh file Not Found ! ${NC}"
		echo ""
		bash modules/linux.sh
			
		exit 1
	fi
	
	

elif [ "$ans" = 2 ]; then

	#clear

	if ! bash templates/packages.sh 2>/dev/null; then
        
	#clear
        echo ""
        echo -e "${RED}Caution : packages.sh file Not Found ! ${NC}"
        echo ""

    	bash modules/linux.sh
	exit 1
	
	fi

elif [ "$ans" = 3 ]; then

        #clear

        if ! bash templates/services.sh 2>/dev/null; then

        #clear
        echo ""
        echo -e "${RED}Caution : services.sh file Not Found ! ${NC}"
        echo ""

        bash modules/linux.sh
        exit 1

        fi


elif [ "$ans" = 4 ]; then

        #clear

        if ! bash templates/process.sh 2>/dev/null; then

        #clear
        echo ""
        echo -e "${RED}Caution : process.sh file Not Found ! ${NC}"
        echo ""

        bash modules/linux.sh
        exit 1

        fi


elif [ "$ans" = 5 ]; then

        #clear

        if ! bash templates/permissions.sh 2>/dev/null; then

        #clear
        echo ""
        echo -e "${RED}Caution : permissions.sh file Not Found ! ${NC}"
        echo ""

        bash modules/linux.sh
        exit 1

        fi


elif [ "$ans" = 6 ]; then
	clear
	bash devpilot.sh



else 
	
 	echo " Plzz Choose valid option to Proceed"
	#exit 1 

fi 








