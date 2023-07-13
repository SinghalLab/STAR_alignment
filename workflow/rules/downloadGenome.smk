rule downloadGenome: 
    output: 
        anno = "datasets/test/data/ref/GRCm39_anno.gtf",
        genome = "datasets/test/data/ref/GRCm39.fa"
    
    shell: 
        "(test -d datasets/test/data/ref || mkdir datasets/test/data/ref) "
        "&& wget https://ftp.ebi.ac.uk/pub/databases/gencode/Gencode_mouse/release_M30/GRCm39.genome.fa.gz -O {output.genome} "
        "&& wget https://ftp.ebi.ac.uk/pub/databases/gencode/Gencode_mouse/release_M30/gencode.vM30.annotation.gtf.gz -O {output.anno} "
        "&& cd datasets/test/data/ref; gunzip *.gz"
    

