#!/usr/bin/perl
use strict;
use warnings;

# Function to count errors in a log file
sub count_errors {
    my ($log_file) = @_;
    my %error_count;
    my $total_errors = 0;
    
    open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        # Look for lines containing "ERROR"
        if ($line =~ /ERROR/) {
            # Extract the specific error message (after timestamp and "ERROR")
            if ($line =~ /\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2} ERROR (.+)/) {
                my $error_msg = $1;
                $error_count{$error_msg}++;
                $total_errors++;
            }
        }
    }
    
    close($fh);
    
    return (\%error_count, $total_errors);
}

# Main script
if (@ARGV < 1) {
    print "Usage: $0 <log_file_path>\n";
    exit 1;
}

my $log_file = $ARGV[0];

if (!-e $log_file) {
    print "Log file '$log_file' does not exist!\n";
    exit 1;
}

my ($error_hash_ref, $total_errors) = count_errors($log_file);
my %error_count = %$error_hash_ref;

print "Error statistics for log file: $log_file\n";
print "="x50 . "\n";
for my $error (sort keys %error_count) {
    print sprintf("Count: %2d | Error: %s\n", $error_count{$error}, $error);
}
print "="x50 . "\n";
print "Total Errors Found: $total_errors\n";

# Save the script to a random named .pl file
my $random_name = "log_parser_" . int(rand(10000)) . ".pl";
open(my $out_fh, '>', $random_name) or die "Could not create output file '$random_name': $!";
print $out_fh <<'EOF';
#!/usr/bin/perl
use strict;
use warnings;

# Function to count errors in a log file
sub count_errors {
    my ($log_file) = @_;
    my %error_count;
    my $total_errors = 0;
    
    open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        # Look for lines containing "ERROR"
        if ($line =~ /ERROR/) {
            # Extract the specific error message (after timestamp and "ERROR")
            if ($line =~ /\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2} ERROR (.+)/) {
                my $error_msg = $1;
                $error_count{$error_msg}++;
                $total_errors++;
            }
        }
    }
    
    close($fh);
    
    return (\%error_count, $total_errors);
}

# Main script
if (@ARGV < 1) {
    print "Usage: $0 <log_file_path>\n";
    exit 1;
}

my $log_file = $ARGV[0];

if (!-e $log_file) {
    print "Log file '$log_file' does not exist!\n";
    exit 1;
}

my ($error_hash_ref, $total_errors) = count_errors($log_file);
my %error_count = %$error_hash_ref;

print "Error statistics for log file: $log_file\n";
print "="x50 . "\n";
for my $error (sort keys %error_count) {
    print sprintf("Count: %2d | Error: %s\n", $error_count{$error}, $error);
}
print "="x50 . "\n";
print "Total Errors Found: $total_errors\n";
EOF

close($out_fh);
print "\nA copy of this script has been saved with a random name: $random_name\n";