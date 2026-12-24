#!/usr/bin/perl

use strict;
use warnings;

use Data::Dumper;

my @discs = [];

while(<>) {
    chomp;

    if ($_ =~ /^Disc #(\d+) has (\d+) positions; at time=(\d+), it is at position (\d+).$/) {
        $discs[$1] = {
            positions => $2,
            offset    => $4 - $3,
        };
    }
}

print Dumper @discs;
