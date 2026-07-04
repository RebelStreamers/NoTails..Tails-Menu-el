#!/bin/bash
## Το NoTails.. Tails Μενού στα Ελληνικά είναι ένα αρθρωτό (modular) Zenity
## σενάριο (script) ανοιχτού κώδικα (open source) για το Tails OS Live USB.
##
## Copyright (C) 2025  Rebelstreamers, version 1.0 από το gamelink.gr
##
## Το πρόγραμμα αυτό μεταφέρεται σε εσάς "AS IS" και χωρίς καμία υποχρέωση από 
## τον δημιουργό του και καλύπτεται απο την AGPLv3 GNU άδεια έκδοσης.

# Αρχικοποίηση του NoTails..Tails script.στα Ελληνικά.
folder_name="NoTails..Tails-Files"
title7="7.Παρακολούθηση των Δικτυακών Συνδέσεων"
echo -e '\033]2;'$title7'\007'

# το ποιο ευκολο αλλά χρήσιμο script γιατί μας πληροφορεί κάθε δευτερόλεπτο 
# ποιοί είναι συνδεμένοι με εμάς είτε ως εξερχόμενη, είτε ως εισερχομενη ..
# Σύνδεση με ότι αυτό σημαίνει.
# Ετσι είναι και στο 1ο script αλλά και μόνο του αν δεν θέλετε να το ανοίζετε
# ή τροποποιήσετε ως εντολή.

# Οι κοινές συναρτήσεις για όλα τα σενάρια είναι στο NT_Functions.sh
source "$HOME/Persistent/$folder_name/NT_Functions.sh"

# πιστοποίησε οτι ειναι Tails OS ή Debian έκδοση Linux
detect_Tails_OS_Linux_Desktop


if [ "$linux_type" == "Tails OS" ]; then 
	watch -n 1 'ss -tuwan | grep -E "ESTAB|State" | grep -v "127.0.0.1" | grep -v "10.200.1.1" '
else 
    watch -n 1 'ss -tuwan | grep -E "ESTAB|State" | grep -v "127.0.0.1" '
fi





