rule alignReads:
    conda
        "../envs/STAR.yaml
    input: 
        reads = "data/rawReads/{samples}.fastq.gz
        anno = "data/ref/GRCm39_anno.gtf"
    output: 
        directory("results/alignedReads/{sample}/")
    shell: 
        "STAR --runThreadN 20 --genomeDir data/ref/starIndex/ "
        "--readFilesIn {input.reads} "
        "--readFilesCommand zcat --quantMode --sjdbGTFfile {input.anno} --outFileNamePrefix {output}/{sample}_"