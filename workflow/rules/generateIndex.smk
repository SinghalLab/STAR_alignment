rule downloadGenome: 
    output: 
        anno = "datasets/test/data/ref/GRCm39_anno.gtf",
        genome = "datasets/test/data/ref/GRCm39.fa"
    
    shell: 
        "(test -d data/ref || mkdir data/ref) "
        "&& wget https://ftp.ebi.ac.uk/pub/databases/gencode/Gencode_mouse/release_M30/GRCm39.genome.fa.gz -O datasets/test/data/ref/GRCm39.fa.gz "
        "&& wget https://ftp.ebi.ac.uk/pub/databases/gencode/Gencode_mouse/release_M30/gencode.vM30.annotation.gtf.gz -O datasets/test/data/ref/GRCm39_anno.gtf.gz "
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