#!/usr/bin/perl

use strict;
use warnings;
use File::Basename;
use Net::SNMP;
use feature 'say';
use feature 'switch';

# Define connection parameters
my $host      = '192.168.1.1';
my $community = 'public';
my $sys_descr_oid = '1.3.6.1.2.1.1.1.0'; # OID for sysDescr

# 1. Create the session object
my ($session, $error) = Net::SNMP->session(
    -hostname  => $host,
    -community => $community,
    -version   => 'snmpv2c', # Can also use 'snmpv1' or 'snmpv3'
);

# Exit cleanly if the connection setup fails
if (!defined $session) {
    say "Session creation failed: $error";
    exit 1;
}

# 2. Execute the GET request
my $result = $session->get_request(-varbindlist => [$sys_descr_oid]);

# 3. Handle the response data
if (!defined $result) {
    say "SNMP GET error: " . $session->error();
    $session->close();
    exit 1;
}

# Print the retrieved value using the OID as the hash key
say "Device Info: " . $result->{$sys_descr_oid};

# 4. Close the session
$session->close();
