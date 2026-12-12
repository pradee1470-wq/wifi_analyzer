#!/bin/bash

# ==========================================
# WIFI PASSWORD STRENGTH ANALYZER
# Developed using Bash Shell Scripting
# ==========================================

clear

echo " "
echo "================================================"
echo "       WIFI PASSWORD STRENGTH ANALYZER"
echo "================================================"
echo "          CYBER SECURITY PROJECT"
echo "          LANGUAGE : BASH"
echo "================================================"

echo " "
echo "[+] Initializing System..."
sleep 1

while true
do
    echo " "
    echo "------------------------------------------------"
    echo "                 MAIN MENU"
    echo "------------------------------------------------"
    echo " 1. Analyze Password"
    echo " 2. Project Information"
    echo " 3. Exit"
    echo "------------------------------------------------"

    read -p "Enter Your Choice: " choice

    case $choice in

    1)
        echo " "
        echo "========== PASSWORD ANALYSIS =========="

        read -s -p "Enter a sample password: " password
        echo " "

        length=${#password}
        score=0

        if [ $length -ge 8 ]; then
            ((score++))
        fi

        if [ $length -ge 12 ]; then
            ((score++))
        fi

        if [[ "$password" =~ [A-Z] ]]; then
            ((score++))
        fi

        if [[ "$password" =~ [a-z] ]]; then
            ((score++))
        fi

        if [[ "$password" =~ [0-9] ]]; then
            ((score++))
        fi

        if [[ "$password" =~ [^a-zA-Z0-9] ]]; then
            ((score++))
        fi

        echo " "
        echo "---------- ANALYSIS RESULT ----------"
        echo "Password Length : $length"
        echo "Security Score  : $score / 6"

        if [ $score -le 2 ]; then
            echo "Strength        : WEAK"
            echo "Suggestion      : Use a longer password."

        elif [ $score -le 4 ]; then
            echo "Strength        : MEDIUM"
            echo "Suggestion      : Add more character variety."

        else
            echo "Strength        : STRONG"
            echo "Suggestion      : Good password complexity."
        fi

        unset password

        echo " "
        echo "======================================"
        ;;

    2)
        echo " "
        echo "========== PROJECT INFORMATION =========="
        echo "Project Name : Wi-Fi Password Analyzer"
        echo "Language     : Bash Shell Scripting"
        echo "Purpose      : Password Strength Analysis"
        echo "Features     : Length and Character Checking"
        echo "=========================================="
        ;;

    3)
        echo " "
        echo "Thank You for Using Our Project!"
        echo "Exiting Analyzer..."
        exit 0
        ;;

    *)
        echo "Invalid Choice! Please Select 1-3."
        ;;
    esac
done
