rule gzipFastqs:
    "../envs/STAR.yaml"

    input: 
        fastqs = "data/{dataset}/aging/rawReads/"

    output: 
        gzipped = expand("data/{dataset}/{organ}/results/alignedReads_trans/{{sample}}.fastq.gz", dataset = DATASET, sample=SAMPLES, organ=ORGANS)

    threads: 20

    shell: 
        "parallel --gnu -j-8 --eta gzip ::: *.fastq"


