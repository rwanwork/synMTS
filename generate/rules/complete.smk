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


########################################
##  Functions
########################################

def Expand_MitoFates_DeepMito (wc):
  all_results = []

  curr_result = [OUTPUT_DIR + "/generate/{r}/07_mitofates_script/all/run-mitofates.sh".format (r=wc.replicate)]
  all_results.extend (curr_result)

  curr_result = [OUTPUT_DIR + "/generate/{r}/02_rename_mts_all/all.tsv".format (r=wc.replicate)]
  all_results.extend (curr_result)

  curr_result = [OUTPUT_DIR + "/generate/{r}/05_deepmito_all/protein.done".format (r=wc.replicate)]
  all_results.extend (curr_result)

  print ("Expand_MitoFates_DeepMito:\t", all_results, file=sys.stderr)

  return all_results


########################################
##  Completion rules
########################################


rule Complete_MitoFates_DeepMito:
  input:
    Expand_MitoFates_DeepMito
  output:
    output_fn1 = PROGRESS_OUTPUT_DIR + "/generate/{replicate}.done"
  shell:
    """
    touch {output.output_fn1}
    """

