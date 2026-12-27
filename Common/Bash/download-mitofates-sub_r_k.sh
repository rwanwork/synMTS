#!/bin/bash
# Copyright 2026 Raymond Wan (rwan.work@gmail.com)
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


while IFS=$'\t' read -r -a myrecord
do
  if [ "${myrecord[3]}" = "MitoFates" ]; then
     continue
  else
    wget https://mitf.cbrc.pj.aist.go.jp/MitoFates/cgi-bin/download.cgi?jobId=${myrecord[3]}\&file=result -O ${myrecord[3]}.tsv
  fi
done < ../config/mitofates-sub_r_k.tsv
