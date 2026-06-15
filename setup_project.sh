#!/bin/bash
echo "Enter your project name: "
read input

#Process Management (The Trap)

cleanup() {
    tar -czf attendance_tracker_${input}_archive.tar.gz attendance_tracker_${input}
    rm -rf attendance_tracker_${input}
    echo "Archive created and directory deleted!"
    exit
}
trap cleanup SIGINT

#Directory Architecture

mkdir -p attendance_tracker_${input}
mkdir -p attendance_tracker_${input}/Helpers
mkdir -p attendance_tracker_${input}/reports

cp config.json attendance_tracker_${input}/Helpers/config.json
cp assets.csv attendance_tracker_${input}/Helpers/assets.csv
cp attendance_checker.py attendance_tracker_${input}/attendance_checker.py
cp reports.log attendance_tracker_${input}/reports/reports.log

#Dynamic Configuration (Stream Editing)

echo "Do you want to update the thresholds? (yes/no): "
read answer

if [ "$answer" == "yes" ]; then
    echo "Enter new Warning threshold (default 75): "
    read warning
    if ! [[ "$warning" =~ ^[0-9]+$ ]]; then
        echo "Invalid input. Using default 75."
        warning=75
    fi
    echo "Enter new Failure threshold (default 50): "
    read failure
    if ! [[ "$failure" =~ ^[0-9]+$ ]]; then
        echo "Invalid input. Using default 50."
        failure=50
    fi

    sed -i "s/75/$warning/g" attendance_tracker_${input}/Helpers/config.json
    sed -i "s/50/$failure/g" attendance_tracker_${input}/Helpers/config.json
    echo "Thresholds updated"
fi

#Environment Validation

if python3 --version; then
    echo "Python3 is installed"
else
    echo "Warning: Python3 is not installed"
fi
