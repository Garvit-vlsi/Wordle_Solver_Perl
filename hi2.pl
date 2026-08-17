use strict;
use warnings;

# Load word list from file
sub load_list {
my ($file_path) = @_;
open my $fh, '<', $file_path or die "Can't open file: $!";
my @words;
while (<$fh>) {
chomp;
push @words, lc($_);
}
close $fh;
return @words;
}




# Input feedback
sub get_feedback {
my ($guess, $try_number) = @_;
while (1) {
print "\nTry $try_number: Your Guess is: $guess\n";
print "Enter feedback (use G,Y,_): ";
my $feedback = <STDIN>;
chomp($feedback);
if ($feedback =~ /^[GY_]{5}$/) {
return split //, $feedback;
} else {
print "INVALID INPUT. Please input carefully\n";
}}}



# Filter word list based on feedback
sub filter_list {
my ($guess, $feedback_ref, $word_list) = @_;
my @filtered;
foreach my $word (@$word_list) {
my @w = split //, $word;
my @g = split //, $guess;
my @f = @$feedback_ref;
my $match = 1;
for my $i (0 .. 4) {
if ($f[$i] eq 'G') {
$match = 0 if $w[$i] ne $g[$i];
}
elsif ($f[$i] eq 'Y') {
if ($w[$i] eq $g[$i] || index($word, $g[$i]) == -1) {
$match = 0;
}}
elsif ($f[$i] eq '_') {
my $seen_elsewhere = 0;
for my $j (0 .. 4) {
next if $i == $j;
if ($g[$j] eq $g[$i] && ($f[$j] eq 'G' || $f[$j] eq 'Y')) {
$seen_elsewhere = 1;
last;
}}
if (!$seen_elsewhere && index($word, $g[$i]) != -1) {
$match = 0;
}}}
push @filtered, $word if $match;
}
return @filtered;
}




# Suggest next guess
sub suggest_best_guess {
my @words = @_;
my %freq;
foreach my $word (@words) {
my @letters = split //, $word;
my %seen;
foreach my $ch (@letters) {
$freq{$ch}++ unless $seen{$ch}++;
}}
my $best_score = -1;
my $best_word = $words[0];
foreach my $word (@words) {
my %seen;
my $score = 0;
foreach my $ch (split //, $word) {
$score += $freq{$ch} unless $seen{$ch}++;
}
if ($score > $best_score) {
$best_score = $score;
$best_word = $word;
}}
return $best_word;
}



# Main program loop
sub main {
my @words = load_list("wordlist.txt");
my @fixed_guesses = ("crane", "sloth");
my @guesses;
my @feedbacks;
for my $i (0 .. 1) {
my $guess = $fixed_guesses[$i];
push @guesses, $guess;
my @fb = get_feedback($guess, $i + 1);
push @feedbacks, \@fb;
@words = filter_list($guess, \@fb, \@words);
if (!@words) {
print " No words remaining. Check your feedback.\n";
return;
}}
for my $i (2 .. 5) {
my $guess = suggest_best_guess(@words);
push @guesses, $guess;
my @fb = get_feedback($guess, $i + 1);
push @feedbacks, \@fb;
if (join('', @fb) eq "GGGGG") {
print "\n Word found in ", $i + 1, " tries: $guess\n";
return;
}
@words = filter_list($guess, \@fb, \@words);
if (!@words) {
print " No words remaining. Check your feedback.\n";
return;
}}
print "\n Failed to solve within 6 tries.\n";
}

main();
