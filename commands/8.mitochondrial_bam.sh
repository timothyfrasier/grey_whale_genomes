#!/bin/bash

for sample in $(<samples);
do 
echo ${sample};
samtools index ${sample}_marked_duplicates.bam;
samtools view -bh ${sample}_marked_duplicates.bam CM051712.1 > ../mitochondria/${sample}_mito.bam;
samtools index ../mitochondria/${sample}_mito.bam; 
done
