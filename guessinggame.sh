#!/usr/bin/env bash
# File: guessinggame.sh

#function to count number of files in the current directory
file_count() {
	# for ls i used the -a flag because i saw in the forum that we should count hidden files also
	ls -a  | wc -l
}

no_of_files=$(file_count)
# create a variable that starts out as false, and turns to true when guess is correct, to stop the loop
guess_is_correct=1

echo "How many files are there in the current directory?"

while [[ $guess_is_correct -eq 1 ]]
do
	read -p "Type your guess and hit Enter: " user_guess
	if [[ $user_guess -gt $no_of_files ]]
	then
		echo "Your guess is too high. Type another guess: "
	elif [[ $user_guess -lt $no_of_files ]]
	then
		echo "Your guess is too low. Type another guess: "
	else
		echo "Congratulations! You guessed the correct number of files in the current directory."
		guess_is_correct=0
		echo "End of program"
	fi
done
