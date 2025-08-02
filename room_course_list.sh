grep "$1" timetable.csv | cut -d "," -f5 | sort | uniq
