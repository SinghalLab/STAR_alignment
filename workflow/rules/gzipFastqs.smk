rule gzipFastqs:
    "../envs/STAR.yaml"

    input: 
        fastqs = "data/{dataset}/aging/rawReads/"

    output: 
        gzipped = expand("data/{dataset}/{organ}/results/alignedReads_trans/{{sample}}.fastq.gz", dataset = DATASET, sample=A_SAMPLES, organ=['aging'])

    threads: 20

    shell: 
        "parallel --gnu -j-2 --eta gzip ::: *.fastq"

