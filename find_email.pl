#!/usr/bin/perl
use strict;
use warnings;

# Regular expression to match email addresses
# This regex checks for:
# - One or more word characters, dots, hyphens, or underscores before @
# - @ symbol
# - Domain name with one or more word characters, dots, or hyphens
# - Top-level domain with at least 2 characters
my $email_regex = qr/\b[\w\.\-]+@[\w\.\-]+\.[a-zA-Z]{2,}\b/;

# Sample text to search for emails (you can replace this with reading from a file)
my $text = 'Contact us at support@example.com or sales@company.org for more info. Invalid: @invalid.com or test@.com';

# Find all email addresses in the text
my @emails = $text =~ /$email_regex/g;

# Print found emails
print "Found emails:\n";
foreach my $email (@emails) {
    print "$email\n";
}

# Optionally, save found emails to a file with a random name
use File::Temp qw(tempfile);
my ($fh, $filename) = tempfile(DIR => '/workspace', SUFFIX => '.txt', UNLINK => 0);
print $fh "Found emails:\n";
foreach my $email (@emails) {
    print $fh "$email\n";
}
close $fh;
print "\nEmails saved to: $filename\n";