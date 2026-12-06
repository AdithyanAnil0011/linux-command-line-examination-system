login_user()
{
  local username
  local password
  local password_hash
 
  echo "     Welcome to the login module     "

  read -r  -p "Enter username: " username
   if [ -z "$username" ]; then
       echo "Username cannot be empty"
       return 1
   fi

  read -r -s -p "Enter password: " password
  echo

   if [ -z "$password" ]; then
     echo "Password cannot be empty"
     return 1
   fi

  password_hash=$(printf '%s' "$password" | sha256sum | cut -d ' ' -f 1)
  
 if grep -Fxq -- "$username,$password_hash" database/users.csv;
 then
    
    current_user="$username"
    
    echo "Login Succesful"
    log_activity "User $username logged in successfully"
    return 0
 else
    echo "Invalid username or password"
      log_activity "Failed login attempt for $username"
   return 1
fi
} 
