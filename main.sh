#!/bin/bash
source modules/registration.sh
source modules/login.sh
source modules/dashboard.sh
source modules/exam.sh
source modules/results.sh
source modules/logger.sh
source modules/timer.sh

current_user=""

while true
do
   echo "      COMMAND LINE TEST      "
   echo "                             "
   echo "1. Login"
   echo "2. Registration"
   echo "3. Exit"
   read -r -p "Enter choice: " choice || break
   case "$choice" in
       1)
        if  login_user; then
              user_dashboard "$current_user"
              current_user=""
        fi
         ;;
       2)
         register_user
         ;;
       3)
         echo "Exiting"
         break
         ;;
       *)
         echo "Invalid Choice"
         ;;
   esac

   echo
done

   
