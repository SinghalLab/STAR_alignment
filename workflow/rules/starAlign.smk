rule starAlignment:
	input:
		trimmed1="rRNAfreeTrimmed/{id}_forward.fastq",
		trimmed2="rRNAfreeTrimmed/{id}_reverse.fastq"
	output:
		"starOut/{id}Unmapped.out.mate1",
		"starOut/{id}Unmapped.out.mate2",
		"starOut/{id}Aligned.sortedByCoord.out.bam",
		"starOut/{id}Log.final.out"
	params:
		prefix="starOut/{id}"
	threads: 10
	shell:
		"""
		~/miniconda2/bin/STAR --runThreadN {threads} --genomeDir genomeIndex --readFilesIn {input.trimmed1} {input.trimmed2} --outFilterIntronMotifs RemoveNoncanonical --outFileNamePrefix {params.prefix} --outSAMtype BAM SortedByCoordinate  --outReadsUnmapped Fastx
		"""