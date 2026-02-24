#!/bin/bash

# Define the input file
input_file="email_list.txt"


# Use sed to extract and display domain names from email-like strings
DOMAINS=$(sed -En 's/^.*@([a-zA-Z0-9]+([.-][a-zA-Z0-9]+)*\.[a-z]{2,})$/\1/p' "$input_file" | sort -u)

# Sort the domain list and display only unique domain names
echo "$DOMAINS"
