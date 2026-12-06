log_activity()
{
   local message="$1"
   local timestamp

   timestamp=$(date "+%d-%m-%Y %H:%M:%S")
   printf '[%s] %s\n' "$timestamp" "$message" >> logs/activity.log

}
