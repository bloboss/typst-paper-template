#!/usr/bin/env perl
use strict;
use warnings;
use utf8;

# Passive voice detector for Typst files
# Detects patterns like "was/is/are/were/been/be + past participle"

my $warnings = 0;
my $file = $ARGV[0] || die "Usage: $0 <file.typ>\n";

# Common irregular past participles
my @past_participles = qw(
  been done gone made taken given written seen said found told
  thought brought bought caught taught left felt kept meant sent
  spent built heard held read led met paid sat set let put shut
  cost cut hit hurt split upset broadcast forecast beaten become
  begun bent broken chosen come driven eaten fallen flown forgotten
  forgiven frozen gotten hidden known ridden risen run seen shown
  spoken stolen sworn taken thrown worn won
);

# Regular past participle pattern: words ending in -ed
my $be_verbs = qr/\b(am|is|are|was|were|be|being|been)\b/i;
my $past_part = qr/\b(\w+ed|@{[join('|', @past_participles)]})\b/i;

open my $fh, '<:encoding(UTF-8)', $file
  or die "Cannot open $file: $!\n";

my $line_num = 0;
while (my $line = <$fh>) {
  $line_num++;

  # Skip Typst comments and code blocks
  next if $line =~ /^\s*\/\//;
  next if $line =~ /^\s*#/;

  # Look for passive voice patterns
  if ($line =~ /($be_verbs)\s+(\w*ly\s+)?($past_part)/) {
    my $match = "$1 $3";
    $match = "$1 $2 $3" if defined $2;

    # Filter out some false positives
    next if $line =~ /has been|have been|had been/i;
    next if $match =~ /is based|are based|was based/i;

    print "WARNING: Possible passive voice at line $line_num:\n";
    print "  $line";
    print "  Pattern: $match\n\n";
    $warnings++;
  }
}

close $fh;

if ($warnings == 0) {
  print "No passive voice issues detected in $file\n";
} else {
  print "Found $warnings potential passive voice issue(s) in $file\n";
  exit 1;
}
