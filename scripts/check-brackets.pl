#!/usr/bin/env perl
use strict;
use warnings;
use utf8;

# Bracket and quotation mark matcher for Typst files
# Checks for matching pairs of (), [], {}, "", ''

my $warnings = 0;
my $file = $ARGV[0] || die "Usage: $0 <file.typ>\n";

my %counters = (
  '(' => 0,
  '[' => 0,
  '{' => 0,
  '"' => 0,
  "'" => 0,
);

my %pairs = (
  '(' => ')',
  '[' => ']',
  '{' => '}',
);

open my $fh, '<:encoding(UTF-8)', $file
  or die "Cannot open $file: $!\n";

my $line_num = 0;
my @stack;

while (my $line = <$fh>) {
  $line_num++;

  # Skip comments
  if ($line =~ s/\/\/.*$//) {
    # Comment removed
  }

  for my $i (0 .. length($line) - 1) {
    my $char = substr($line, $i, 1);

    if ($char eq '(' || $char eq '[' || $char eq '{') {
      push @stack, { char => $char, line => $line_num };
      $counters{$char}++;
    }
    elsif ($char eq ')' || $char eq ']' || $char eq '}') {
      my $expected = $char eq ')' ? '(' :
                     $char eq ']' ? '[' : '{';

      if (@stack && $stack[-1]->{char} eq $expected) {
        pop @stack;
        $counters{$expected}--;
      } else {
        print "ERROR: Unmatched closing '$char' at line $line_num\n";
        print "  $line";
        $warnings++;
      }
    }
    elsif ($char eq '"') {
      $counters{'"'}++;
    }
    elsif ($char eq "'") {
      # Single quotes - check if it's not an apostrophe
      if ($i == 0 || substr($line, $i-1, 1) =~ /\s/) {
        $counters{"'"}++;
      }
    }
  }
}

close $fh;

# Check for unmatched opening brackets
for my $item (@stack) {
  my $char = $item->{char};
  my $line = $item->{line};
  print "ERROR: Unmatched opening '$char' from line $line\n";
  $warnings++;
}

# Check quotation marks (should be even)
if ($counters{'"'} % 2 != 0) {
  print "WARNING: Odd number of double quotes (" .
        $counters{'"'} . ")\n";
  $warnings++;
}

if ($counters{"'"} % 2 != 0) {
  print "WARNING: Odd number of single quotes (" .
        $counters{"'"} . ") (may include apostrophes)\n";
  # Don't count this as an error since apostrophes are common
}

if ($warnings == 0) {
  print "All brackets and quotes are properly matched in $file\n";
} else {
  print "Found $warnings bracket/quote matching issue(s) in $file\n";
  exit 1;
}
