rule trimmomatic:
	input:
		read1="RawReads/{id}_1.fastq",
		read2="RawReads/{id}_2.fastq"
	output:
		fp="Trimmed/{id}_forward_paired.fastq.gz",
		fu="Trimmed/{id}_forward_unpaired.fastq.gz",
		rp="Trimmed/{id}_reverse_paired.fastq.gz",
		ru="Trimmed/{id}_reverse_unpaired.fastq.gz"
	log:
		"QC/trimming/{id}.log"
	threads: 4
	shell:
		"~/miniconda2/bin/trimmomatic PE -threads {threads} {input.read1} {input.read2} {output.fp} {output.fu} {output.rp} {output.ru} ILLUMINACLIP:TruSeq3-PE-2.fa:2:30:10:2:keepBothReads SLIDINGWINDOW:4:20 TRAILING:3 MINLEN:36 2>{log}"
