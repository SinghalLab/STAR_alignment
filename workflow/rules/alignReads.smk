rule alignReads:
    conda:
        "../envs/STAR.yaml"
        
    input: 
        reads = "datasets/test/data/rawReads/{sample}.fastq.gz",
        anno = "datasets/test/data/ref/GRCm39_anno.gtf"
       
    output:
        "results/alignedReads/{sample}_ReadsPerGene.out.tab"
        
    params:
        outdir = "results/alignedReads/{sample}/"
       
    shell: 
        "STAR --runThreadN 20 --genomeDir data/ref/starIndex/ --genomeLoad LoadAndKeep --outReadsUnmapped Fastx "
        "--readFilesIn {input.reads} "
        "--readFilesCommand zcat --quantMode GeneCounts --sjdbGTFfile {input.anno} --outFileNamePrefix {params.outdir}/{sample}_ --outSAMtype BAM SortedByCoordinate"