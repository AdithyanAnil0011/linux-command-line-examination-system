view_results()
{
  local username="$1"
 local name score total percentage exam_date exam_time

  echo "           EXAMINATION HISTORY            "
  echo "Username: $username"
  if grep -q "^$username," database/results.csv; then

     printf "%-10s %-15s %-15s %-12s\n" \ "Score" "Percentage" "Date" "Time"

     grep "^$username," database/results.csv |
  
     while IFS=',' read -r name score total percentage exam_date exam_time
        do
 
           printf "%-10s %-15s %-15s %-12s\n"  "$score/$total" "$percentage%" "$exam_date" "$exam_time"

        done
  else
    echo "NO examination records found"
  fi  
}

