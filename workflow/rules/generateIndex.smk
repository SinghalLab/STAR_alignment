rule downloadGenome: 
    output: 
        anno = "datasets/test/data/ref/GRCm39_anno.gtf",
        genome = "datasets/test/data/ref/GRCm39.fa"
    
    shell: 
        "(test -d data/ref || mkdir data/ref) "
        "&& wget https://ftp.ebi.ac.uk/pub/databases/gencode/Gencode_mouse/release_M30/GRCm39.genome.fa.gz -O data/ref/GRCm39.fa.gz "
        "&& wget https://ftp.ebi.ac.uk/pub/databases/gencode/Gencode_mouse/release_M30/gencode.vM30.annotation.gtf.gz -O data/ref/GRCm39_anno.gtf.gz "
        "&& cd data/ref; gunzip *.gz"
    


rule generateIndex:

    conda:
        "../envs/STAR.yaml
    
    input:
        genome = "data/ref/GRCm39.fa"
        anno = "data/ref/GRCm39_anno.gtf"
    
    output: 
        directory("data/ref/starIndex/")
        
    shell: 
        "STAR --runThreadN 20 --runMode genomeGenerate --genomeDir {output}  "
        "--genomeFastaFiles {input.genome} --sjdbGTFfile {input.anno} --sjdbOverhang 100"
