rule trimmedQC:
	input:
		"Trimmed/{id}_{direction}_paired.fastq.gz"
	output:
		zip="QC/trimmedqc/{id}_{direction}_paired_fastqc.zip",
		html="QC/trimmedqc/{id}_{direction}_paired_fastqc.html"
	params:
		path="QC/trimmedqc/"
	threads: 1
	shell:
		"~/miniconda2/bin/fastqc {input} --threads {threads} -O {params}"
