#!/bin/bash

files=("add_users_to_group.sh" "create_users.sh" "delete_users.sh")

for file in "${files[@]}"
do
    chmod +x "$file"
done
