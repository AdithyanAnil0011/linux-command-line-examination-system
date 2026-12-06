
countdown()
{
 local remaining_time="$1"
 
while [ "$remaining_time" -gt 0 ]
do
   printf "\033[s\033[1A\r\033[2KTime remaining: %2d seconds\033[u" "$remaining_time"
   sleep 1
   ((remaining_time--))
done

}

stop_countdown()
{
   local pid="$1"
   if [ -n "$pid" ]; then
        kill "$pid" 2>/dev/null
        wait "$pid" 2>/dev/null
   fi

   return 0

}
