# Create count matrix from read count files 
#-------------------------------------------------------------------------------

# Parse args
args <- commandArgs(trailingOnly = F)
path_data <- args[6]
organism <- args[7]

# Merge readCount files into count matrix
ff <- list.files( path = "data/Tie1/readCounts", pattern = "*ReadsPerGene.out.tab$", full.names = TRUE )
counts.files <- lapply( ff, read.table, skip = 4 )
counts <- as.data.frame( sapply( counts.files, function(x) x[ , 2 ] ) )
ff <- gsub( "_R1.ReadsPerGene.out.tab", "", ff )
ff <- gsub( "data/Tie1/readCounts/", "", ff )
colnames(counts) <- ff
row.names(counts) <- counts.files[[1]]$V1

# Load metadata table
meta <- read.table("data/Tie1/metadata/test_metadata.tsv", header = TRUE)
rownames(meta) <- meta$sampleID
meta <- meta[,-1]


