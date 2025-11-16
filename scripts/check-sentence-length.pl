#!/usr/bin/env perl
use strict;
use warnings;
use utf8;

# Long sentence detector for Typst files
# Warns about sentences with more than 25 words

my $warnings = 0;
my $file = $ARGV[0] || die "Usage: $0 <file.typ>\n";
my $max_words = $ARGV[1] || 25;

open my $fh, '<:encoding(UTF-8)', $file
  or die "Cannot open $file: $!\n";

my $line_num = 0;
my $text = "";

# Read the entire file, skipping code blocks
while (my $line = <$fh>) {
  $line_num++;

  # Skip Typst comments and code blocks
  next if $line =~ /^\s*\/\//;
  next if $line =~ /^\s*#/;
  next if $line =~ /^\s*=/; # Skip headings

  # Remove markup
  $line =~ s/\*\*?//g;  # Remove bold
  $line =~ s/__?//g;    # Remove italics
  $line =~ s/\[|\]//g;  # Remove brackets
  $line =~ s/#\w+//g;   # Remove Typst functions

  $text .= " " . $line;
}

close $fh;

# Split into sentences
my @sentences = split /(?<=[.!?])\s+/, $text;

my $sent_num = 0;
for my $sentence (@sentences) {
  $sent_num++;

  # Clean up the sentence
  $sentence =~ s/^\s+|\s+$//g;
  next if length($sentence) < 10;  # Skip very short fragments

  # Count words
  my @words = split /\s+/, $sentence;
  my $word_count = scalar @words;

  if ($word_count > $max_words) {
    print "WARNING: Long sentence ($word_count words, " .
          "limit: $max_words):\n";
    my $preview = substr($sentence, 0, 100);
    $preview .= "..." if length($sentence) > 100;
    print "  $preview\n\n";
    $warnings++;
  }
}

if ($warnings == 0) {
  print "No long sentences detected in $file\n";
  print "(Checked $sent_num sentences, limit: $max_words words)\n";
} else {
  print "Found $warnings long sentence(s) in $file\n";
  exit 1;
}
