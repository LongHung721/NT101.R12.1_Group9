#!/usr/bin/perl -w
use strict;
use warnings;
select STDOUT; $| = 1;

while (<>) {
    my @parts = split;
    my $url = $parts[0];

    if ($url =~ m{^http://127\.0\.0\.1/}) {
        print "\n";
    } elsif ($url =~ /example\.com/) {
        print "http://127.0.0.1/stop.html\n";
    } elsif ($url =~ /\.(jpe?g|png|gif|bmp|webp)(\?.*)?$/i) {
        print "http://127.0.0.1/myimage.jpg\n";
    } else {
        print "\n";
    }
}
