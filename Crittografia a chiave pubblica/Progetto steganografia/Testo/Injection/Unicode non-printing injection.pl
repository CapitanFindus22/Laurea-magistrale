#!/usr/bin/perl

#Basato su "A New Text Steganography Method By Using Non-Printing Unicode Characters", A. E. Ali

use strict;
use warnings;
use utf8;
use Encode qw(encode_utf8);

binmode( STDOUT, ':raw' );

my $c = chr(0x200C);
my $d = chr(0x200D);

my %inj = (
    'A' => [$c],
    'B' => [$d],
    'C' => [ $c, $c ],
    'D' => [ $d, $c ],
    'E' => [ $c, $d ],
    'F' => [ $d, $d ],
    'G' => [ $c, $c, $c ],
    'H' => [ $c, $c, $d ],
    'I' => [ $c, $d, $d ],
    'J' => [ $d, $d, $d ],
    'K' => [ $c, $d, $c ],
    'L' => [ $d, $c, $c ],
    'M' => [ $d, $d, $c ],
    'N' => [ $d, $c, $d ],
    'O' => [ $c, $c, $c, $c ],
    'P' => [ $c, $c, $c, $d ],
    'Q' => [ $c, $c, $d, $c ],
    'R' => [ $c, $d, $c, $c ],
    'S' => [ $d, $c, $c, $c ],
    'T' => [ $c, $c, $d, $d ],
    'U' => [ $d, $d, $c, $c ],
    'V' => [ $c, $d, $d, $c ],
    'W' => [ $d, $c, $c, $d ],
    'X' => [ $c, $d, $d, $d ],
    'Y' => [ $d, $d, $d, $c ],
    'Z' => [ $d, $c, $d, $d ],

    ' ' => [ $c, $c, $c, $c, $c ],

    '0' => [ $c, $c, $c, $d, $c ],
    '1' => [ $c, $c, $c, $d, $d ],
    '2' => [ $c, $c, $d, $c, $c ],
    '3' => [ $c, $c, $d, $c, $d ],
    '4' => [ $c, $c, $d, $d, $c ],
    '5' => [ $c, $c, $d, $d, $d ],
    '6' => [ $c, $d, $c, $c, $c ],
    '7' => [ $c, $d, $c, $c, $d ],
    '8' => [ $c, $d, $c, $d, $c ],
    '9' => [ $c, $d, $c, $d, $d ],

    '.' => [ $c, $d, $d, $c, $c ],
    ',' => [ $c, $d, $d, $c, $d ],
    ';' => [ $c, $d, $d, $d, $c ],
    ':' => [ $c, $d, $d, $d, $d ],

    '!' => [ $d, $c, $c, $c, $c ],
    '?' => [ $d, $c, $c, $c, $d ],

    "'" => [ $d, $c, $c, $d, $c ],
    '"' => [ $d, $c, $c, $d, $d ],

    '-' => [ $d, $c, $d, $c, $c ],
    '(' => [ $d, $c, $d, $c, $d ],
    ')' => [ $d, $c, $d, $d, $c ],
);

# File in cui salvare
open( my $fh, '>', 'output.txt' ) or die "Could not open file $!";

print "Inserisci il messaggio da inserire: ";
chomp( my $msg = <STDIN> );

print "Inserisci la stringa in cui inserirlo: ";
chomp( my $cover = <STDIN> );

# Togli caratteri di controllo
$cover =~ s/[\x00-\x1F\x7F-\x9F]//g;

my $i = 0;

my $t = '';

my @a = ();

my $new = "";

# Per ogni carattere da inserire
for my $char ( split //, $cover ) {

    last if $msg eq "";

    #Prendi primo carattere
    $t = substr( $msg, 0, 1 );

    #Prendi stringa sostitutiva
    @a = @{ $inj{ uc($t) } };

    #Aggiungi stringa sost. al risultato
    foreach my $ch (@a) {
        $new .= $ch;
    }

    #Aggiungi char originale
    $new .= $char;

    #Char ok, toglilo
    $msg = substr( $msg, 1 );

    $i = $i + 1;

}

#Aggiungi eventuale testo cover rimanente
$new .= substr( $cover, $i );

# Salva risultato nel file
print $fh encode_utf8($new);

close $fh or die "Could not close file $!";
