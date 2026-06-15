# Setup Project Script

## Video Walkthrough
https://www.loom.com/share/d235bb7fffb74c1e9f5f60190936609b

## How to run it

Make sure these 4 files are in the same folder as the script:
- attendance_checker.py
- assets.csv
- config.json
- reports.log

Then run:
./setup_project.sh

Follow the prompts on the screen and it will set everything up for you.

## How to trigger the archive

While the script is running press Ctrl+C and it will save everything into a file called attendance_tracker_{yourname}_archive.tar.gz and delete the incomplete folder.

To get your files back run:
tar -xzf attendance_tracker_{yourname}_archive.tar.gz
