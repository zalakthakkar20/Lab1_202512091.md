room="$1"
awk -F ',' 'NR>1 {print $5}' timetable.csv | sort | uniq > all.txt
awk -F ',' -v r="$room" '$5==r {print $5}' timetable.csv | sort | uniq > used.txt
grep -v -f used.txt all.txt
