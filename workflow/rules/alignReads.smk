rule alignQuantReads:
    conda
        "../envs/STAR.yaml
    input: 
        reads="data/{dataset}/fastq_files/{samples}.fastq.gz
        anno="ref/GRC_m39_gtf/GRC_m39.gtf"
    output: 
        aligned_reads/{sample}/
    shell: 
        "STAR --runThreadN 20 --genomeDir references/genomeDir "
        "--readFilesIn {input.reads} "
        "--readFilesCommand zcat --quantMode --sjdbGTFfile {input.anno} --outFileNamePrefix"