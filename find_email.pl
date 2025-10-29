#!/usr/bin/perl
use strict;
use warnings;

# This script finds email addresses in a given text using regex

my $text = 'Contact us at support@example.com or sales@company.org for more information. Invalid: @invalid.com, also test@sub.domain.co.uk';

# Regular expression to match email addresses
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/;

# Find all email addresses
my @emails = $text =~ /($email_regex)/g;

print "Found email addresses:\n";
foreach my $email (@emails) {
    print "$email\n";
}

# Save found emails to a file with a random name
my $random_name = "email_output_" . int(rand(10000)) . ".txt";
open(my $fh, '>', $random_name) or die "Could not open file '$random_name' $!";
foreach my $email (@emails) {
    print $fh "$email\n";
}
close($fh);

print "\nEmails saved to: $random_name\n";