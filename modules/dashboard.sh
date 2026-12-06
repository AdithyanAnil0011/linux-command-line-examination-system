user_dashboard()

{
local username="$1"
local choice

while true 
do 
 echo "                           "
 echo "        USER DASHBOARD      "
 echo "                            "

 echo "Welcome, $username "

echo "1. Take Test "
echo "2. View Results "
echo "3. Logout "

read -r -p "Enter choice:" choice || break

case "$choice" in
  1)
    take_test "$username"
    ;;
  2)
    view_results "$username"
    ;;
  3)
   echo "Logging out...."
   log_activity "User $username logged out" 
   break
   ;;
  *)
   echo "invalid selection"
   ;;

esac
echo
done
} 
