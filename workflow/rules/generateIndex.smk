rule downloadGenome: 
    output: 
        anno = "datasets/test/data/ref/GRCm39_anno.gtf",
        genome = "datasets/test/data/ref/GRCm39.fa"
    
    shell: 
        "(test -d datasets/test/data/ref || mkdir datasets/test/data/ref) "
        "&& wget config["genome"] -O {output.genome} "
        "&& wget config["annotations"] -O {output.anno} "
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