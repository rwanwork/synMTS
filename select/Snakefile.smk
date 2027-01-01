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


import pandas as pd

from snakemake.utils import validate, min_version

##  Set the minimum snakemake version
min_version ("8.0")


##################################
##  Configuration files
configfile: "config/config.yml"
validate (config, schema = "config/config.schema.yml")

greps_panda = pd.read_table (config["group_reps"], sep='\t', lineterminator='\n')
greps_panda.set_index ("ID", drop=False, inplace=True)
validate (greps_panda, schema="config/group-reps.schema.yml")

select_order_panda = pd.read_table (config["select_order"], sep='\t', lineterminator='\n')
select_order_panda.set_index ("Name", drop=False, inplace=True)
validate (select_order_panda, schema="config/select-order.schema.yml")


##################################
##  Define global constraints on wildcards
wildcard_constraints:
  method = "\\d+",
  protein = "atp8|atp9|cox2|hac1|mmf1",
  replicate = "\\d+",
  greps = "A|B",
  gproteins = "X|Y",
  real = "oxa1|su9"


##################################
##  Include additional functions and rules
include:  "config/global-vars.smk"

include:  "rules/copy.smk"

include:  "rules/real.smk"

include:  "rules/fasta_mts.smk"
include:  "rules/hydrophilicity.smk"
include:  "rules/streme.smk"
include:  "rules/mts-all.smk"

include:  "rules/properties.smk"

include:  "rules/gather-paper.smk"

include:  "rules/complete.smk"


##################################
##  Top-level rule
rule all:
  input:
    PROGRESS_OUTPUT_DIR + "/select/A_atp8.done",
    PROGRESS_OUTPUT_DIR + "/select/A_atp9.done",
    PROGRESS_OUTPUT_DIR + "/select/A_cox2.done"

