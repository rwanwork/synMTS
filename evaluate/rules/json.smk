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


##################################
##  Define rules
##################################

rule JSON_to_TSV:
  input:
    input_fn1 = OUTPUT_DIR + "/evaluate/main/01_deepmito_copy/{method}_{protein}_{replicate}.json"
  output:
    output_fn1 = OUTPUT_DIR + "/evaluate/main/02_deepmito_parse/{method}_{protein}_{replicate}.tsv"
  log:
    log_fn1 = OUTPUT_DIR + "/evaluate/main/02_deepmito_parse/{method}_{protein}_{replicate}.log"
  shell:
    """
    Perl/parse-deepmito.pl --input {input.input_fn1} >{output.output_fn1} 2>{log.log_fn1}
    """


