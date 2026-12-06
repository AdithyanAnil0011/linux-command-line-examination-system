#!/bin/bash

register_user()
{
local username
local password
local confirm_password
local password_hash

echo "         Welcome to the registration module        "
echo "                                 "
read -p " enter username: " username

if [ -z "$username" ]; then
   echo "Username cannot be empty"
   return
fi

if [[ ! "$username" =~ ^[a-zA-Z0-9_]+$ ]]; then
   echo "Invalid username format"
   return
fi

if grep -q "^$username," database/users.csv; then
   echo "Username already exists"
   return
fi

read -s -p " enter password: " password
echo

if [ -z "$password" ]; then
  echo "password cannot be empty"
  return
fi

if [ "${#password}" -lt 8 ]; then
   echo "password must contain at least 8 characters"
   return 
fi

echo

read -s -p " Confirm password: " confirm_password
echo

if [ "$password" = "$confirm_password" ]; then

     password_hash=$(printf '%s' "$password" | sha256sum | cut -d ' ' -f 1)
     if printf '%s,%s\n' "$username" "$password_hash" >> database/users.csv; then
        echo "Registration Successful"
          log_activity "User $username registered successfully"
        return 0
     else
        echo "Error: Unable to save user credentials"
        return 1
     fi

else
     echo "passwords does not match"
fi 

}
