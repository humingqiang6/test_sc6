#!/usr/bin/perl
use strict;
use warnings;
use List::Util qw(shuffle);

# Create an initial array
my @array = (1..10);

print "Original array: @array\n";

# Manipulate the array: reverse, add elements, sort
@array = reverse @array;
print "Reversed array: @array\n";

push @array, (11, 12, 13);
print "Array after adding elements: @array\n";

@array = sort { $a <=> $b } @array;
print "Sorted array: @array\n";

# Shuffle the array
@array = shuffle(@array);
print "Shuffled array: @array\n";

# Generate a random filename
my $random_filename = "array_output_" . int(rand(10000)) . ".txt";

# Write the final array to the random filename
open my $fh, '>', $random_filename or die "Cannot open file '$random_filename': $!";
print $fh "Final array: @array\n";
close $fh;

print "Array saved to file: $random_filename\n";