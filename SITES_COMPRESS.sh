#!/bin/bash
date="$(date +%d-%m-%Y)"
echo "Where to save all sites? Press Enter to use default path (/var/backup/sites$date))"
read SAVE_DIRECTORY
# If no directory is specified, create and use the default directory.
if [ -z "$SAVE_DIRECTORY" ]; then
	mkdir /var/backup/sites_$date
	SAVE_DIRECTORY="/var/backup/sites_$date"
	echo "Sites will be saved to $SAVE_DIRECTORY"
else
	echo "$SAVE_DIRECTORY"
	echo "Sites will be saved to $SAVE_DIRECTORY"
fi
cd $SAVE_DIRECTORY || exit 1
# Check write access to the directory
touch $SAVE_DIRECTORY/test_writing_file
if ! [ -f $SAVE_DIRECTORY/test_writing_file ]; then
	echo "Something wrong with writing to $SAVE_DIRECTORY"
else
	rm $SAVE_DIRECTORY/test_writing_file
	echo "It's ok with writing to $SAVE_DIRECTORY"
	echo "$(ls /var/www/)"
	echo "What sites to save?"
	read -a SITES_ARRAY
	# Pack each site from the array in turn
	for i in "${SITES_ARRAY[@]}"; do
		echo "Started packing $i..."
		mkdir $i
		cd $i || exit 1
		tar -czf ${i}.tar.gz /var/www/${i}/web
		echo "Done packing $i."
		cd ..
	done
fi
echo "Script done. Results:"
ls -lha $SAVE_DIRECTORY
