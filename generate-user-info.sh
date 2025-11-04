#!/bin/bash

# Script to simulate PowerShell functionality by getting user information and saving to a random .ps1 file

# Get current user information
USERNAME=$(whoami)
USER_ID=$(id -u)
GROUP_ID=$(id -g)
HOME_DIR=$(echo $HOME)
HOSTNAME=$(hostname)
CURRENT_DATE=$(date)

# Generate random number for filename
RANDOM_NUM=$(printf '%04d' $((RANDOM % 10000)))

# Create content for the .ps1 file (PowerShell format)
cat > "user_info_${RANDOM_NUM}.ps1" << EOF
@{
    UserName = '$USERNAME'
    UserID = '$USER_ID'
    GroupID = '$GROUP_ID'
    HomeDirectory = '$HOME_DIR'
    ComputerName = '$HOSTNAME'
    Date = '$CURRENT_DATE'
}
EOF

# Display the name of the created file
NEW_FILE="user_info_${RANDOM_NUM}.ps1"
echo "Current user information has been saved to: $NEW_FILE"
echo "User Info:"
echo "  Username: $USERNAME"
echo "  UserID: $USER_ID"
echo "  GroupID: $GROUP_ID"
echo "  Home Directory: $HOME_DIR"
echo "  Computer: $HOSTNAME"