rule downloadGenome: 
    output: 
        anno = "datasets/test/data/ref/GRCm39_anno.gtf",
        genome = "datasets/test/data/ref/GRCm39.fa"
    
    shell: 
        "(test -d datasets/test/data/ref || mkdir datasets/test/data/ref) "
        "&& wget https://ftp.ebi.ac.uk/pub/databases/gencode/Gencode_mouse/release_M30/GRCm39.genome.fa.gz -O {output.genome} "
        "&& wget https://ftp.ebi.ac.uk/pub/databases/gencode/Gencode_mouse/release_M30/gencode.vM30.annotation.gtf.gz -O {output.anno} "
        "&& cd datasets/test/data/ref; gunzip *.gz"
    


rule generateIndex:
    conda:
        "../envs/STAR.yaml"
    
    input:
        genome = "datasets/test/data/ref/GRCm39.fa",
        anno = "datasets/test/data/ref/GRCm39_anno.gtf"
    
    output: 
        "data/ref/starIndex/genomeParameters.txt"
        
    shell: 
        "STAR --runThreadN 20 --runMode genomeGenerate --genomeDir data/ref/starIndex/  "
        "--genomeFastaFiles {input.genome} --sjdbGTFfile {input.anno} --sjdbOverhang 100"
        
        
        
rule alignReads:
    conda:
        "../envs/STAR.yaml"
        
    input: 
        reads = "datasets/test/data/rawReads/{sample}.fastq.gz",
        anno = "datasets/test/data/ref/GRCm39_anno.gtf"
       
    output:
        "datasets/test/results/alignedReads/{sample}_ReadsPerGene.out.tab"
        
    params:
        outdir = "datasets/test/results/alignedReads"
       
    shell: 
        "STAR --runThreadN 20 --genomeDir datasets/test/data/ref/starIndex/ --genomeLoad LoadAndKeep --outReadsUnmapped Fastx "
        "--readFilesIn {input.reads} "
        "--readFilesCommand zcat --quantMode GeneCounts --sjdbGTFfile {input.anno} --outFileNamePrefix {params.outdir}/{sample}_ --outSAMtype BAM SortedByCoordinate"