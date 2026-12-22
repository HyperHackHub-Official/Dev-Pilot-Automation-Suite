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



echo ""
echo ""
#read -p " Project Name  : " project_name
read -p " 1. AWS Region     : " aws_region
read -p " 2. Access Key     : " access_key
read -p " 3. Secret Key     : " secret_key
#read -p " 4. AMI ID         : " AMI_ID
read -p " 1. Vpc Name     : " vpc_name
read -p " 2. Cidr_block   : " cidr_range


#mkdir -p "../../../output/$project_name"

#cd "../../../output/$project_name"

#---------------------------------- Provider.tf --------------------------------------------------

cat > provider.tf <<EOF
provider "aws" {
  region     = "$aws_region"
  access_key = "$access_key"
  secret_key = "$secret_key"
}
EOF


cat > main.tf <<EOF

resource "aws_vpc" "main" {
  cidr_block       = "$cidr_range"
  instance_tenancy = "default"

  tags = {
    Name = "$vpc_name"
  }
}


EOF

