This is the workflow for calculating CpG methylation rate in targeted regions.
Output format:
Understand the output columns
The expected output may look like this, depending on the original BED columns:
chr	start	end	width	strand	name	coverage	numCs	numTs	percent_methylation
1	1001	1500	500	*	TSS1	20	15	5	0.75
1	2001	2500	500	*	TSS2	40	8	32	0.20
1	3001	3500	500	*	TSS3	10	0	10	0.00
1	4001	4500	500	*	TSS4	NA	NA	NA	NA

Column	Meaning
chr	Chromosome
start	Region start, 1-based
end	Region end, inclusive
width	Length of the genomic region in bp
strand	Both strands considered (*)
name	Original region ID from the BED file, if provided
coverage	Total methylation observations across the region
numCs	Total methylated cytosine counts
numTs	Total unmethylated cytosine counts
percent_methylation	Regional methylation fraction, ranging from 0 to 1
