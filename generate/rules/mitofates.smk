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

def Expand_Methods_MitoFates (wc):
  all_results = []

  for curr_method in config["generate"]["methods"]:
    curr_result = [OUTPUT_DIR + "/generate/{r}/04_protein/{curr}/{p}.fasta".format (r=wc.replicate, curr=curr_method, p=wc.protein)]
    all_results.extend (curr_result)

  print ("Expand_Methods_MitoFates:\t", all_results, file=sys.stderr)

  return all_results


def Expand_Sub_R_K_Methods_MitoFates (wc):
  all_results = []

  for curr_method in config["generate"]["methods"]:
    #print ("XXX\t" + str (curr_method) + "\n", file=sys.stderr)
    curr_result = [OUTPUT_DIR + "/generate/{r}/04_sub_r_k_protein/{curr}/{p}.fasta".format (r=wc.replicate, curr=curr_method, p=wc.protein)]
    all_results.extend (curr_result)

  print ("Expand_Sub_R_K_Methods_MitoFates:\t", all_results, file=sys.stderr)

  return all_results


def Expand_MitoFates_Commands (wc):
  all_results = []

  for curr_seq in config["protein"]["sequences"]:
    #print ("XXX\t" + curr_seq + "\n", file=sys.stderr)
    curr_result = [OUTPUT_DIR + "/generate/{r}/06_mitofates_cmd/all/{curr}.sh".format (r=wc.replicate, curr=curr_seq)]
    all_results.extend (curr_result)
    curr_result = [OUTPUT_DIR + "/generate/{r}/06_sub_r_k_mitofates_cmd/all/{curr}.sh".format (r=wc.replicate, curr=curr_seq)]
    all_results.extend (curr_result)

  print ("Expand_MitoFates_Commands:\t", all_results, file=sys.stderr)

  return all_results


########################################
##  Merge across all methods for MitoFates
########################################

rule Merge_MitoFates:
  input:
    Expand_Methods_MitoFates
  output:
    output_fn1 = OUTPUT_DIR + "/generate/{replicate}/05_mitofates/all/{protein}.fasta"
  shell:
    """
    cat {input} >{output.output_fn1}
    """


rule Substitute_R_K_Merge_MitoFates:
  input:
    Expand_Sub_R_K_Methods_MitoFates
  output:
    output_fn1 = OUTPUT_DIR + "/generate/{replicate}/05_sub_r_k_mitofates/all/{protein}.fasta"
  shell:
    """
    cat {input} >{output.output_fn1}
    """


########################################
##  Create local script to run MitoFates
########################################

rule MitoFates_Command:
  input:
    input_fn1 = OUTPUT_DIR + "/generate/{replicate}/05_mitofates/all/{protein}.fasta"
  output:
    output_fn1 = OUTPUT_DIR + "/generate/{replicate}/06_mitofates_cmd/all/{protein}.sh"
  params:
    replicate = "{replicate}",
    protein = "{protein}"
  run:
    import os

    os.makedirs (f"{INPUT_DIR}/mitofates/", exist_ok=True)

    with open (output[0], "w") as outfp:
      outfp.write (f"{PERL_SOFTWARE} {MITOFATES_SOFTWARE} {input[0]} fungi >{INPUT_DIR}/mitofates/{params.protein}_{params.replicate}.tsv 2>{INPUT_DIR}/mitofates/{params.protein}_{params.replicate}.log\n")


rule Substitute_R_K_MitoFates_Command:
  input:
    input_fn1 = OUTPUT_DIR + "/generate/{replicate}/05_sub_r_k_mitofates/all/{protein}.fasta"
  output:
    output_fn1 = OUTPUT_DIR + "/generate/{replicate}/06_sub_r_k_mitofates_cmd/all/{protein}.sh"
  params:
    replicate = "{replicate}",
    protein = "{protein}"
  run:
    import os

    os.makedirs (f"{INPUT_DIR}/mitofates_subrk/", exist_ok=True)

    with open (output[0], "w") as outfp:
      outfp.write (f"{PERL_SOFTWARE} {MITOFATES_SOFTWARE} {input[0]} fungi >{INPUT_DIR}/mitofates_subrk/{params.protein}_{params.replicate}.tsv 2>{INPUT_DIR}/mitofates_subrk/{params.protein}_{params.replicate}.log\n")


########################################
##  Combine all of the shell commands
########################################

rule Create_MitoFates_Script:
  input:
    Expand_MitoFates_Commands
  output:  OUTPUT_DIR + "/generate/{replicate}/07_mitofates_script/all/run-mitofates.sh"
  run:
    with open (output[0], "w") as outfp:
      outfp.write ("#!/bin/bash\n\n")
      for f in input:
        with open (f, "r") as infp:
          for line in infp:
            outfp.write (line)

