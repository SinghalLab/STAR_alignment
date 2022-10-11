library("DESeq2")
library("biomaRt")

# Create deseq2 object
dds <- DESeqDataSetFromMatrix(countData = counts,
                              colData = meta,
                              design = ~ genotype)

# Minimal pre-filtering remove genes with counts < 10
keep <- rowSums(counts(dds)) >= 10
dds <- dds[keep,]

# Set reference level 
dds$genotype <- relevel(dds$genotype, ref = "WT")

# Perform DGE analysis
dds <- DESeq(dds)
res <- results(dds)

# order by p value
resOrdered <- res[order(res$pvalue),]

# Replace gene IDs with gene symbols 
#-------------------------------------------------------------------------------
# Extract GENCODE IDs and remove version number
geneID <- rownames(resOrdered)
geneID <- sapply(strsplit(geneID, ".", fixed=T), function(x) x[1])
# Build mart object
mart <- useEnsembl(biomart = "ensembl", 
                   dataset = "mmusculus_gene_ensembl", 
                   mirror = "useast")
# Retrieve symbols
symbol <- getBM(filters = "ensembl_gene_id",
                attributes = c("ensembl_gene_id","mgi_symbol"),
                values = geneID, 
                mart = mart)

resOrdered$ensembl_gene_id <- geneID

test <- merge(as.data.frame(resOrdered), as.data.frame(symbol), by.x = "ensembl_gene_id", by.y = "ensembl_gene_id", all = TRUE)


