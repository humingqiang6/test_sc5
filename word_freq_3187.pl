#!/usr/bin/perl
use strict;
use warnings;

# Check if a filename was provided
if (@ARGV != 1) {
    print "Usage: $0 <filename>\n";
    exit 1;
}

my $filename = $ARGV[0];

# Check if the file exists
unless (-e $filename) {
    print "Error: File '$filename' does not exist.\n";
    exit 1;
}

# Open the file for reading
open(my $fh, '<', $filename) or die "Could not open file '$filename': $!";

# Hash to store word frequencies
my %word_count;

# Read the file line by line
while (my $line = <$fh>) {
    # Convert to lowercase and extract words (sequences of letters and numbers)
    while ($line =~ /(\w+)/g) {
        my $word = lc($1);  # Convert to lowercase for case-insensitive counting
        $word_count{$word}++;
    }
}

# Close the file handle
close($fh);

# Print the word frequencies, sorted by count in descending order
print "Word frequencies in '$filename':\n";
print "-" x 40 . "\n";

for my $word (sort { $word_count{$b} <=> $word_count{$a} } keys %word_count) {
    printf "%-20s : %d\n", $word, $word_count{$word};
}