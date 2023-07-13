rule downloadGenome: 
    output: 
        anno = "ref/GRCm38_anno.gtf",
        genome = "ref/GRCm38.fa"
    
    shell: 
        "(test -d ref || mkdir ref) "
        "&& wget https://ftp.ebi.ac.uk/pub/databases/gencode/Gencode_mouse/release_M10/GRCm38.p4.genome.fa.gz -O {output.genome}.gz "
        "&& wget https://ftp.ebi.ac.uk/pub/databases/gencode/Gencode_mouse/release_M10/gencode.vM10.annotation.gtf.gz -O {output.anno}.gz "
        "&& cd ref; gunzip *.gz"
    
