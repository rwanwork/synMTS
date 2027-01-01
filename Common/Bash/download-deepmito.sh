#!/bin/bash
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


##  This script has to be run in the Common/Bash/ directory since it employs relative paths
while IFS=$'\t' read -r -a myrecord
do
  ##  Ignore the row if the 5th column (0-based) has the word "DeepMito"
  if [ "${myrecord[4]}" = "DeepMito" ]; then
     continue
  else
    wget https://busca.biocomp.unibo.it/deepmito/${myrecord[4]}/getjson/ -O ../Input/deepmito/${myrecord[4]}.json
  fi
done < ../config/deepmito.tsv
