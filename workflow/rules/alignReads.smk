rule alignReads:
    conda:
        "../envs/STAR.yaml"
        
    input: 
        reads = expand("data/MS150/aging/rawReads/{{sample}}.fastq.gz", sample = A_SAMPLES),
        index = "ref/starIndex38/genomeParameters.txt",
        anno = "ref/GRCm38_anno.gtf"
       
    output:
       expand("data/{dataset}/{organ}/results/alignedReads_trans/{{sample}}_ReadsPerGene.out.tab", dataset = DATASET, sample=A_SAMPLES, organ=['aging'])

    params:
        indir = "data/MS150/aging/rawReads",
        outdir = "data/MS150/aging/results/alignedReads_trans"
        
    threads: 20
       
    shell: 
        "gunzip data/MS150/aging/rawReads/{wildcards.sample}.fastq.gz && STAR --runThreadN 20 --genomeDir ref/starIndex38/ "
        "--readFilesIn {params.indir}/{wildcards.sample}.fastq "
        "--quantMode TranscriptomeSAM GeneCounts --sjdbGTFfile {input.anno} --outFileNamePrefix {params.outdir}/{wildcards.sample}_ --outSAMtype BAM SortedByCoordinate  "
        "--outSAMstrandField intronMotif"