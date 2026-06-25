#!/usr/bin/perl

use strict;
use warnings;
use feature 'say';
use feature 'switch';
use File::Basename;

sub get_random {
    return int(rand 11);
}

say "random_number => ", get_random();

my $filename = basename($0);
say $filename;

my @reports = ('GreatPlains', 'Analytics', 'SystemLogs');

foreach (@reports) {
    say $_;  # Prints each report name automatically
}


$_ = "The report status is SUCCESS";

if (/SUCCESS/) {  # Perl automatically checks $_ here
    say "Found success!"; }
    else {
    say "Didn't find success!";
    }


my @colors = ('red', 'blue', 'green');

my $first_color = shift(@colors); 
say "$first_color";


sub create_user {
    my $username = shift;
    my $email    = shift;
    my $password = shift;

    insert_into_db($username, $email, $password);
}
