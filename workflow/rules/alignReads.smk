rule alignReads:
    conda:
        "../envs/STAR.yaml"
        
    input: 
        reads = "data/rawReads/{samples}.fastq.gz",
        anno = "data/ref/GRCm39_anno.gtf"
       
    output:
        "results/alignedReads/{sample}/{sample}_ReadsPerGene.out.tab"
        
    params:
        outdir = "results/alignedReads/{sample}/"
       
    shell: 
        "STAR --runThreadN 20 --genomeDir data/ref/starIndex/ --genomeLoad LoadAndKeep --outReadsUnmapped Fastx "
        "--readFilesIn {input.reads} "
        "--readFilesCommand zcat --quantMode GeneCounts --sjdbGTFfile {input.anno} --outFileNamePrefix {params.outdir}/{sample}_ --outSAMtype BAM SortedByCoordinate"