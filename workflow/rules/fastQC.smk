rule fastqc:
	input:
		"RawReads/{id}_{rep}.fastq"
	output:
		zip="QC/rawfastqc/{id}_{rep}_fastqc.zip",
		html="QC/rawfastqc/{id}_{rep}_fastqc.html"
	params:
		path="QC/rawfastqc/"
	threads: 1
	shell:
		"~/miniconda2/bin/fastqc {input} --threads {threads} -O {params}"