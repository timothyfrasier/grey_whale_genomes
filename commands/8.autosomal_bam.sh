#!/bin/bash

#-----------------------------------#
# Commands for separating autosomal # 
# chromosomes from mtDNA            #
#-----------------------------------#

for sample in $(<samples);
do
echo ${sample};
#samtools index ${sample}_marked_duplicates.bam;
#-----------------------------------------------------------------#
# Normally would index before filtering but already did this when #
# processing the mitochondrial sequences                          #
#-----------------------------------------------------------------#
samtools view -bh ${sample}_marked_duplicates.bam CM051665.1 CM051666.1 CM051667.1 CM051668.1 CM051669.1 CM051670.1 CM051671.1 CM051672.1 CM051673.1 CM051674.1 CM051675.1 CM051676.1 CM051677.1 CM051678.1 CM051679.1 CM051680.1 CM051681.1 CM051682.1 CM051683.1 CM051684.1 CM051685.1 > ../autosomes/${sample}_auto.bam;
samtools index ../autosomes/${sample}_auto.bam;
done

