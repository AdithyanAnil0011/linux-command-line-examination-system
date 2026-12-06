take_test()
{

local timer_pid
local exam_date
local exam_time

local username="$1"
local time_limit=15
local start_time
local remaining_time
local read_status
local percentage


local score=0
local total_questions=0

local user_answer

local id question optA optB optC optD correct_answer

echo "Welcome to the examination, $username"
echo "Time limit: $time_limit seconds per question"
echo

while IFS=',' read -r id question optA optB optC optD correct_answer
do
  echo "Question $id: $question"
  echo
  echo "A. $optA"
  echo "B. $optB"
  echo "C. $optC"
  echo "D. $optD"
  echo

start_time=$SECONDS

while true
do

remaining_time=$((time_limit - (SECONDS - start_time)))

if [ "$remaining_time" -le 0 ]; then
   echo "Time's up"
   user_answer=""
   break
fi

printf "Time remaining: %2d seconds\n" "$remaining_time"
printf "Enter your answer(A/B/C/D): " 

countdown "$remaining_time" &
timer_pid=$!

trap 'stop_countdown "$timer_pid"; printf "\nExamination interrupted\n"; exit 130' SIGINT


read -r -t "$remaining_time" user_answer < /dev/tty
read_status=$?

stop_countdown "$timer_pid"
trap - SIGINT

if [ "$read_status" -gt 128 ]; then
   echo
   echo "Time's up"
   user_answer=""
   break
elif [ "$read_status" -ne 0 ]; then
   echo "Input interupted"
   return 1
fi

user_answer="${user_answer^^}"

if [[ "$user_answer" =~ ^[ABCD]$ ]]; then
    break
else
   echo "Invalid input.Please try again"
fi
done

if [ -z "$user_answer" ]; then
   :

elif [ "$user_answer" = "$correct_answer" ]; then 
    ((score++))
  echo "Correct Answer"
else
  echo "Wrong Answer"
fi
  

((total_questions ++))

done < database/question.csv

if [ "$total_questions" -gt 0 ]; then
  percentage=$((score * 100 / total_questions))
else
   percentage=0
fi

exam_date=$(date +%d-%m-%Y)
exam_time=$(date +%H:%M:%S)


echo "           TEST  COMPLETED          "
echo "Your score: $score / $total_questions"
log_activity "User $username completed test with $score / $total_questions"
echo "Percentage: $percentage%"

printf '%s,%s,%s,%s,%s,%s\n' "$username" "$score" "$total_questions" "$percentage" "$exam_date" "$exam_time" >> database/results.csv

}
