#!/usr/bin/perl

use strict;
use warnings;
die unless @ARGV == 2;
my ($file_in,$file_out)=@ARGV;

open(IN,"<$file_in");
open(OUT,">$file_out"); 
my @t;
my $lref; 
my $lvar; 
my $all_var = 0; # will count total number of variants in input file
my $nonpass_var = 0;
my $pass_var = 0;
while(<IN>)
{
	my $l=$_; 
	chomp($l);
	if($l=~/^#/) { print OUT $l, "\n"; next; }
	else {
	$all_var++;
	@t=split("\t",$l); 
	$l=~s/SVTYPE=//g;
	$lref=length($t[3]); 
	$lvar=length($t[4]);
	if(abs($lref-$lvar)<=100 && $lref<=101 && $lvar<=101)
	{  
	print OUT $l,"\n"; 
	$pass_var++;
	}
	else
	{
	$nonpass_var++;
	}
	}
}
# Filter summary:
print "Number of total variants:$all_var\n";
print "Number of variants failing indel filter:$nonpass_var\n";
print "Number of variants passing indel filter:$pass_var\n";

close IN; 
close OUT;
