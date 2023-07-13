rule generateGTF:
    conda:
        "../envs/stringtie.yaml"
        
    input: 
        reads = expand("data/MS150/aging/results/alignedReads_trans/{{sample}}_Aligned.sortedByCoord.out.bam", sample = A_SAMPLES),
        guide_anno = "ref/GRCm38_anno.gtf"
       
    output:
       gtf = expand("data/{dataset}/{organ}/results/stringtie/{{sample}}.gtf", dataset = DATASET, sample=A_SAMPLES, organ=['aging'])

        
    threads: 20
       
    shell: 
        "stringtie {input.reads} -G {input.anno} -o {output.gtf} -p 20"

#-----------------------------------------------------------------------------------------------

rule mergeGTFs:
    conda:
        "../envs/stringtie.yaml"
        
    input: 
        gtf = "data/{dataset}/{organ}/results/stringtie/"",
        guide_anno = "ref/GRCm38_anno.gtf"
       
    output:
       merged_gtf = "data/{dataset}/{organ}/results/stringtie/merged.gtf"

        
    threads: 20
       
    shell: 
        "stringtie --merge -G {input.anno} -o {output.gtf} -p 20 echo $(find {input.gtf} -type f)"

#-----------------------------------------------------------------------------------------------

rule mergeGTFs:
    conda:
        "../envs/stringtie.yaml"
        
    input: 
        gtf = "data/{dataset}/{organ}/results/stringtie/"",
        merged_gtf = "data/{dataset}/{organ}/results/stringtie/merged.gtf"
       
    output:
       ballgown_files = directory("data/{dataset}/{organ}/results/stringtie/ballgown_input"),
       gtf = expand("data/{dataset}/{organ}/results/stringtie/{{sample}}_out.gtf", dataset = DATASET, sample=A_SAMPLES, organ=['aging'])

        
    threads: 20
       
    shell: 
        "stringtie {input.reads} -B {output.ballgown_files} -e -G {input.anno} -o {output.gtf} -p 20"