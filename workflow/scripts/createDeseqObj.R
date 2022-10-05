library("DESeq2")


dds <- DESeqDataSetFromMatrix(countData = counts,
                              colData = meta,
                              design = ~ batch + genotype)
dds