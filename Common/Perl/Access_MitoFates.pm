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
package Access_MitoFates;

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
our @EXPORT = qw (GetMitoFatesID GetMitoFatesMethod GetMitoFatesProtein GetMitoFatesProbability GetMitoFatesPrediction);

##  Directories where Perl modules are stored
use lib qw (. ../../Common/Perl/);


##  0-based positions in the MitoFates file format
my $MITOFATES_ID_POS = 0;
my $MITOFATES_METHOD_POS = 1;
my $MITOFATES_PROTEIN_POS = 2;
my $MITOFATES_PROBABILITY_POS = 3;
my $MITOFATES_PREDICTION_POS = 4;


sub GetMitoFatesID {
  my ($record) = @_;

  my @tmp = split /\t/, $record;

  return ($tmp[$MITOFATES_ID_POS]);
}


sub GetMitoFatesMethod {
  my ($record) = @_;

  my @tmp = split /\t/, $record;

  return ($tmp[$MITOFATES_METHOD_POS]);
}


sub GetMitoFatesProtein {
  my ($record) = @_;

  my @tmp = split /\t/, $record;

  return ($tmp[$MITOFATES_PROTEIN_POS]);
}


sub GetMitoFatesProbability {
  my ($record) = @_;

  my @tmp = split /\t/, $record;

  return ($tmp[$MITOFATES_PROBABILITY_POS]);
}


sub GetMitoFatesPrediction {
  my ($record) = @_;

  my @tmp = split /\t/, $record;

  return ($tmp[$MITOFATES_PREDICTION_POS]);
}

