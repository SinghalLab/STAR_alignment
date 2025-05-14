rule generateIndex:
    conda:
        "envs/STAR.yaml"
    
    input:
        get_index_files 
    
    output: 
        "ref/{species}/starIndex/genomeParameters.txt"

    threads: 20
        
    shell: 
        "STAR --runThreadN {threads} --runMode genomeGenerate --genomeDir ref/{wildcards.species}/starIndex/ "
        "--genomeFastaFiles {input[0]} --sjdbGTFfile {input[1]} --sjdbOverhang 100"

#--------------------------------------------------------------------------------

rule circAlignReads:
    conda:
        "envs/STAR.yaml"
        
    input: 
        get_index_files,
        reads1 = expand(DATA + "rawReads/{{sample}}_1.fastq.gz", sample = SAMPLES),
        reads2 = expand(DATA + "rawReads/{{sample}}_2.fastq.gz", sample = SAMPLES),
        index = "ref/{species}/starIndex/genomeParameters.txt"
        
       
        
       
    output:
        alignment = expand(DATA + "results/circReads/{{sample}}_{{species}}_Aligned.sortedByCoord.out.bam", sample=SAMPLES, species=SPECIES)

    params:
        indir = DATA + "rawReads/",
        outdir = DATA + "/results/circReads"
        
    threads: 32
       
    shell: 
        "STAR --runThreadN {threads} --genomeDir ref/{wildcards.species}/starIndex/ "
        "--readFilesIn {params.indir}/{wildcards.sample}_1.fastq.gz {params.indir}/{wildcards.sample}_2.fastq.gz --readFilesCommand zcat "
        "--outReadsUnmapped Fastx "
        "--outSJfilterOverhangMin 15 15 15 15 --alignSJoverhangMin 15 --alignSJDBoverhangMin 15 "
        "--seedSearchStartLmax 30 --outFilterMultimapNmax 20 --outFilterScoreMin 1 --outFilterMatchNmin 1 "
        "--outFilterMismatchNmax 2 --chimSegmentMin 15 --chimSegmentMax 15 --chimScoreSeparation 10 ----chimJunctionOverhangMin 15"
        "--outFileNamePrefix {params.outdir}/{wildcards.sample}_{wildcards.species}_ --outSAMtype BAM SortedByCoordinate"



