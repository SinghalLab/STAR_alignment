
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
        
  