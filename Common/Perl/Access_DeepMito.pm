#!/usr/bin/env perl
# Copyright 2026-2027 Raymond Wan (rwan.work@gmail.com)
#   https://github.com/rwanwork/synMTS
#
# This file is part of synMTS.
#
# synMTS is free software: you can redistribute it and/or modify it
# under the terms of the GNU General Public License as published by the
# Free Software Foundation, either version 3 of the License, or (at your
# option) any later version.
#
# synMTS is distributed in the hope that it will be useful, but
# WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU
# General Public License for more details.
#
# You should have received a copy of the GNU General Public License along
# with this program. If not, see <https://www.gnu.org/licenses/>.


##  Define the namespace
package Access_DeepMito;

use FindBin qw ($Bin);
use lib $FindBin::Bin;  ##  Search the directory where the script is located

##  Employ strict, warnings, and diagnostics
use strict;
use warnings;
use diagnostics;

##  Define this module's version
our $VERSION = '1.00';

##  Inherit from the Exporter module
use base 'Exporter';

##  Set of subroutines to be exported
our @EXPORT = qw (GetDeepMitoID GetDeepMitoMethod GetDeepMitoProtein GetDeepMitoPredicted GetDeepMitoScore);

##  Directories where Perl modules are stored
use lib qw (. ../../Common/Perl/);

##  0-based positions in the DeepMito file format
my $DEEPMITO_ID_POS = 0;
my $DEEPMITO_METHOD_POS = 1;
my $DEEPMITO_PROTEIN_POS = 2;
my $DEEPMITO_PREDICTED_POS = 3;
my $DEEPMITO_SCORE_POS = 4;


sub GetDeepMitoID {
  my ($record) = @_;

  my @tmp = split /\t/, $record;

  return ($tmp[$DEEPMITO_ID_POS]);
}


sub GetDeepMitoMethod {
  my ($record) = @_;

  my @tmp = split /\t/, $record;

  return ($tmp[$DEEPMITO_METHOD_POS]);
}


sub GetDeepMitoProtein {
  my ($record) = @_;

  my @tmp = split /\t/, $record;

  return ($tmp[$DEEPMITO_PROTEIN_POS]);
}


sub GetDeepMitoPredicted {
  my ($record) = @_;

  my @tmp = split /\t/, $record;

  return ($tmp[$DEEPMITO_PREDICTED_POS]);
}


sub GetDeepMitoScore {
  my ($record) = @_;

  my @tmp = split /\t/, $record;

  return ($tmp[$DEEPMITO_SCORE_POS]);
}

