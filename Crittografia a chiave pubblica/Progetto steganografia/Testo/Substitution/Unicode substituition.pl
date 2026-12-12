#!/usr/bin/perl

use strict;
use warnings;
use utf8;
use Encode qw(encode_utf8);

binmode( STDOUT, ':raw' );

my %subst = (

    # Maiuscole

    # Cirillico
    'A' => 'А',
    'B' => 'В',
    'C' => 'С',
    'E' => 'Е',
    'H' => 'Н',
    'I' => 'І',
    'J' => 'Ј',
    'K' => 'К',
    'Q' => 'Ԛ',
    'S' => 'Ѕ',
    'T' => 'Т',
    'X' => 'Х',

    # Cherokee
    'D' => 'Ꭰ',
    'G' => 'Ꮐ',
    'L' => 'Ꮮ',
    'P' => 'Ꮲ',
    'V' => 'Ꮩ',
    'W' => 'Ꮃ',
    'Z' => 'Ꮓ',

    # Greco
    'M' => 'Μ',
    'N' => 'Ν',
    'O' => 'Ο',
    'Y' => 'Υ',

    # Sillabario aborigeno canadese unificato
    'F' => 'ᖴ',
    'U' => 'ᑌ',

    # Lisu
    'R' => 'ꓣ',

    # Minuscole

    # Cirillico
    'a' => 'а',
    'c' => 'с',
    'e' => 'е',
    'i' => 'і',
    'j' => 'ј',
    'o' => 'о',
    'p' => 'р',
    'q' => 'ԛ',
    'r' => 'г',
    's' => 'ѕ',
    'w' => 'ԝ',
    'y' => 'У',

    # Estensioni IPA
    'g' => 'ɡ',

    # Forme numeriche
    'd' => 'ⅾ',
    'l' => 'ⅼ',
    'm' => 'ⅿ',
    'v' => 'ⅴ',
    'x' => 'ⅹ',

    # Latino esteso
    'f' => 'ꞙ',

    # Cherokee
    'b' => 'Ꮟ',
    'h' => 'Ꮒ',

    #Greco
    'k' => 'κ',

    # Armeno
    'n' => 'ո',
    'u' => 'ս',

    # Copto
    'z' => 'ⲍ',

    # Simboli alfanumerici matematici
    't' => '𝚝',

    # Punteggiatura
    '.' => '․',
    ',' => '‚',
    ':' => '꞉',
    ';' => ';',
    '-' => '‑',
    '!' => '！',
    '?' => '？',
    '(' => '（',
    ')' => '）',
    '[' => '［',
    ']' => '］',
    '{' => '｛',
    '}' => '｝',
    ' ' => ' ',

);

# File in cui salvare
open( my $fh, '>:raw', 'output.txt' ) or die "Could not open file: $!";

print "Inserisci il messaggio da inserire: ";
chomp( my $msg = <STDIN> );

print "Inserisci la stringa in cui inserirlo: ";
chomp( my $cover = <STDIN> );

# Togli caratteri di controllo
$cover =~ s/[\x00-\x1F\x7F-\x9F]//g;

my $i = 0;

# Per ogni carattere da inserire
for my $char ( split //, $msg ) {

    # Skip se non è possibile sostituzione
    next unless exists $subst{$char};

    # Trova carattere sostituibile dopo posizione i
    $i = index( $cover, $char, $i );

    # Se non trovo nulla interrompo
    last if $i == -1;

    # Sostituisci
    substr( $cover, $i, 1 ) = $subst{$char};

    # Metti i dopo carattere sostituito
    $i = $i + 1;

}

# Salva risultato nel file
print $fh encode_utf8($cover);

close $fh or die "Could not close file $!";
