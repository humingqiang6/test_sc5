#!/usr/bin/perl
use strict;
use warnings;

# Sample text containing email addresses
my $text = "Please contact us at support\@example.com or sales\@company.org for more information. You can also reach admin\@test.net";

# Use regex to find all email addresses
my @emails = $text =~ /[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}/g;

# Print the found email addresses
print "Found emails: " . join(", ", @emails) . "\n";

# Save the emails to a file with a random name
my $random_name = "email_output_" . int(rand(10000)) . ".txt";
open(my $fh, '>', $random_name) or die "Could not open file '$random_name' $!";
print $fh "Found emails: " . join(", ", @emails) . "\n";
close($fh);

print "Emails saved to file: $random_name\n";