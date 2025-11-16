#!/usr/bin/env perl
use strict;
use warnings;
use utf8;

# Line length checker for Typst files
# Warns about lines longer than 80 characters (excluding URLs)

my $warnings = 0;
my $file = $ARGV[0] || die "Usage: $0 <file.typ>\n";
my $max_length = $ARGV[1] || 80;

open my $fh, '<:encoding(UTF-8)', $file
  or die "Cannot open $file: $!\n";

my $line_num = 0;
while (my $line = <$fh>) {
  $line_num++;
  chomp $line;

  # Create a version without URLs for length checking
  my $check_line = $line;

  # Remove URLs (http://, https://, ftp://, etc.)
  $check_line =~ s{\b(?:https?|ftp)://\S+}{}g;

  # Remove email addresses
  $check_line =~ s{\b[\w.-]+@[\w.-]+\.\w+\b}{}g;

  # Remove DOIs
  $check_line =~ s{\b(?:doi:|DOI:)\s*\S+}{}gi;

  # Check length
  my $length = length($check_line);

  if ($length > $max_length) {
    print "WARNING: Line $line_num exceeds $max_length characters " .
          "(length: $length)\n";
    my $preview = substr($line, 0, 100);
    $preview .= "..." if length($line) > 100;
    print "  $preview\n\n";
    $warnings++;
  }
}

close $fh;

if ($warnings == 0) {
  print "All lines in $file are within $max_length characters\n";
} else {
  print "Found $warnings line(s) exceeding $max_length characters " .
        "in $file\n";
  exit 1;
}
