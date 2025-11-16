#!/usr/bin/env perl
use strict;
use warnings;
use utf8;

# Nominalization detector for Typst files
# Detects words with common nominalization suffixes

my $warnings = 0;
my $file = $ARGV[0] || die "Usage: $0 <file.typ>\n";

# Common nominalization patterns
my @patterns = (
  { suffix => 'tion',  desc => '-tion' },
  { suffix => 'sion',  desc => '-sion' },
  { suffix => 'ment',  desc => '-ment' },
  { suffix => 'ness',  desc => '-ness' },
  { suffix => 'ity',   desc => '-ity' },
  { suffix => 'ance',  desc => '-ance' },
  { suffix => 'ence',  desc => '-ence' },
  { suffix => 'ency',  desc => '-ency' },
  { suffix => 'ancy',  desc => '-ancy' },
  { suffix => 'al',    desc => '-al' },
);

# Whitelist: common acceptable nominalizations
my %whitelist = map { $_ => 1 } qw(
  information education section introduction conclusion
  discussion question application version decision
  position direction attention function relation
  system problem program algorithm method data
  analysis process research development implementation
  evaluation performance measurement experiment
);

open my $fh, '<:encoding(UTF-8)', $file
  or die "Cannot open $file: $!\n";

my $line_num = 0;
while (my $line = <$fh>) {
  $line_num++;

  # Skip Typst comments and code blocks
  next if $line =~ /^\s*\/\//;
  next if $line =~ /^\s*#/;

  for my $pattern (@patterns) {
    my $suffix = $pattern->{suffix};
    my $desc = $pattern->{desc};

    # Find words with this suffix
    while ($line =~ /\b(\w{4,}$suffix)\b/gi) {
      my $word = lc($1);

      # Skip if whitelisted
      next if exists $whitelist{$word};

      print "INFO: Potential nominalization at line $line_num:\n";
      print "  Word: '$word' (suffix: $desc)\n";
      print "  $line\n";
      $warnings++;
    }
  }
}

close $fh;

if ($warnings == 0) {
  print "No nominalization issues detected in $file\n";
} else {
  print "Found $warnings potential nominalization(s) in $file\n";
  print "(These are informational; not all nominalizations are bad)\n";
}
