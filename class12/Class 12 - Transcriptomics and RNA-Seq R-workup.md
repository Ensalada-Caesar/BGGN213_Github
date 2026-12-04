# Transcriptomics and RNA-Seq
Caesar De La Fuente

I was unable to make class on 11/6/2026, so please let me know if I have
gone over material that was not covered.

## Background

Use RNA-Seq to characterize the transcriptomes of four different Airway
Smooth Muscle (ASM) cell lines treated with the anti-inflammatory
dexamethasone (a synthetic glucocorticoid steroid).

# Setup

Need to install DESeq2 to analyze RNA-Seq data. Can install through
Bioconductor

``` r
#install.packages("BiocManager")
#BiocManager::install("DESeq2")
library(BiocManager)
library(DESeq2)
```

## Import countData and colData

DESeq2 is separated into `countData` and `colData`, where one has the
individual reads for every gene within every sample, and the other has
the meta data for every column of said reads.

``` r
# Open up the countData and have the data frame start from the first data column
counts <- read.csv("airway_scaledcounts.csv", row.names = 1)
head(counts)
```

                    SRR1039508 SRR1039509 SRR1039512 SRR1039513 SRR1039516
    ENSG00000000003        723        486        904        445       1170
    ENSG00000000005          0          0          0          0          0
    ENSG00000000419        467        523        616        371        582
    ENSG00000000457        347        258        364        237        318
    ENSG00000000460         96         81         73         66        118
    ENSG00000000938          0          0          1          0          2
                    SRR1039517 SRR1039520 SRR1039521
    ENSG00000000003       1097        806        604
    ENSG00000000005          0          0          0
    ENSG00000000419        781        417        509
    ENSG00000000457        447        330        324
    ENSG00000000460         94        102         74
    ENSG00000000938          0          0          0

``` r
# Open up the metaData, you don't need to columns here
metadata <- read.csv("airway_metadata.csv")
head(metadata)
```

              id     dex celltype     geo_id
    1 SRR1039508 control   N61311 GSM1275862
    2 SRR1039509 treated   N61311 GSM1275863
    3 SRR1039512 control  N052611 GSM1275866
    4 SRR1039513 treated  N052611 GSM1275867
    5 SRR1039516 control  N080611 GSM1275870
    6 SRR1039517 treated  N080611 GSM1275871

> Q1. How many genes are in this data set?

``` r
nrow(counts)
```

    [1] 38694

We have 38694 genes in this data set.

> Q2. How many ‘control’ cell lines do we have?

``` r
# Since we know that every other cell line is control, just take the total number of rows and divide by 2
(nrow(metadata))/2
```

    [1] 4

There are 4 control cell lines

## Toy differential gene expression

Let’s do some exploratory data analysis.

Let’s first find the sample `id` in the metadata for every control, then
calculate the mean counts per gene across the control samples

``` r
## Base R method
# First index for every row of data that is a control cell line from the meta data
control <- metadata[metadata[,"dex"]=="control",]
# Then use that to index for control sample columns within the count data
control.counts <- counts[ ,control$id]
# Get the mean counts per gene of the controls (add up counts per gene and divide by 4 control lines)
control.mean <- rowSums( control.counts )/4 
# Preview the the first 5 means
head(control.mean)
```

    ENSG00000000003 ENSG00000000005 ENSG00000000419 ENSG00000000457 ENSG00000000460 
             900.75            0.00          520.50          339.75           97.25 
    ENSG00000000938 
               0.75 

``` r
## dplyr method
# Load dplyr package
library(dplyr)
```

    Attaching package: 'dplyr'

    The following object is masked from 'package:Biobase':

        combine

    The following object is masked from 'package:matrixStats':

        count

    The following objects are masked from 'package:GenomicRanges':

        intersect, setdiff, union

    The following object is masked from 'package:GenomeInfoDb':

        intersect

    The following objects are masked from 'package:IRanges':

        collapse, desc, intersect, setdiff, slice, union

    The following objects are masked from 'package:S4Vectors':

        first, intersect, rename, setdiff, setequal, union

    The following objects are masked from 'package:BiocGenerics':

        combine, intersect, setdiff, setequal, union

    The following object is masked from 'package:generics':

        explain

    The following objects are masked from 'package:stats':

        filter, lag

    The following objects are masked from 'package:base':

        intersect, setdiff, setequal, union

``` r
# Filter for control meta data
control <- metadata %>% filter(dex=="control")
# Use that filter to extract control data rows from count data
control.counts <- counts %>% select(control$id) 
# Get means
control.mean <- rowSums(control.counts)/4
# Preview
head(control.mean)
```

    ENSG00000000003 ENSG00000000005 ENSG00000000419 ENSG00000000457 ENSG00000000460 
             900.75            0.00          520.50          339.75           97.25 
    ENSG00000000938 
               0.75 

> Q3. How would you make the above code in either approach more robust?
> Is there a function that could help here?

Could use length() instead of the number 4 when creating the mean, or
you could rowSums or rowMeans to directly get that answer for each
gene/row.

> Q4. Follow the same procedure for the treated samples (i.e. calculate
> the mean per gene across drug treated samples and assign to a labeled
> vector called treated.mean)

``` r
## Base R method
# First index for every row of data that is a treated cell line from the meta data
treated <- metadata[metadata[,"dex"]=="treated",]
# Then use that to index for treated sample columns within the count data
treated.counts <- counts[ ,treated$id]
# Get the mean counts per gene of the treated (add up counts per gene and divide by 4 treated lines)
treated.mean <- rowSums( treated.counts )/4 
# Preview the the first 5 means
head(treated.mean)
```

    ENSG00000000003 ENSG00000000005 ENSG00000000419 ENSG00000000457 ENSG00000000460 
             658.00            0.00          546.00          316.50           78.75 
    ENSG00000000938 
               0.00 

Combine our two sets of means into a data frame for future use and ease
of access

``` r
meancounts <- data.frame(control.mean, treated.mean)
head(meancounts)
```

                    control.mean treated.mean
    ENSG00000000003       900.75       658.00
    ENSG00000000005         0.00         0.00
    ENSG00000000419       520.50       546.00
    ENSG00000000457       339.75       316.50
    ENSG00000000460        97.25        78.75
    ENSG00000000938         0.75         0.00

It’s difficult to plot raw counts as there’s a chance that one group of
samples was sequenced at higher depth than the other for non-biological
reasons. Usually, you would normalize by sequencing depth per sample,
but for now, we’ll use `colSums()` to show the sum of the mean counts
across all genes for each group

``` r
colSums(meancounts)
```

    control.mean treated.mean 
        23005324     22196524 

> Q5 (a). Create a scatter plot showing the mean of the treated samples
> against the mean of the control samples

``` r
plot(meancounts, xlab = "control", ylab = "treated")
```

![](Class-12---Transcriptomics-and-RNA-Seq-R-workup_files/figure-commonmark/unnamed-chunk-9-1.png)

> Q5 (b).You could also use the ggplot2 package to make this figure
> producing the plot below. What geom\_?() function would you use for
> this plot?

You would use geom_point() to generate a similar scatterplot

``` r
library(ggplot2)

# Use geom_point() and the alpha argument to make a semi-translucent scatterplot
ggplot(meancounts, aes(x = control.mean, y = treated.mean)) + 
  geom_point(alpha = 0.3)
```

![](Class-12---Transcriptomics-and-RNA-Seq-R-workup_files/figure-commonmark/unnamed-chunk-10-1.png)

> Q6. Try plotting both axes on a log scale. What is the argument to
> plot() that allows you to do this?

It’s difficult to see data in the bottom left corner. We should
log-scale the data using the `log` argument.

``` r
# Base R version
plot(meancounts, log = "xy", xlab = "log Control", ylab = "log Treated")
```

    Warning in xy.coords(x, y, xlabel, ylabel, log): 15032 x values <= 0 omitted
    from logarithmic plot

    Warning in xy.coords(x, y, xlabel, ylabel, log): 15281 y values <= 0 omitted
    from logarithmic plot

![](Class-12---Transcriptomics-and-RNA-Seq-R-workup_files/figure-commonmark/unnamed-chunk-11-1.png)

``` r
# ggplot2 version
ggplot(meancounts, aes(x = control.mean, y = treated.mean)) + 
  geom_point(alpha = 0.3) + 
  scale_x_continuous(trans = "log2") +
  scale_y_continuous(trans = "log2")
```

    Warning in scale_x_continuous(trans = "log2"): log-2 transformation introduced
    infinite values.

    Warning in scale_y_continuous(trans = "log2"): log-2 transformation introduced
    infinite values.

![](Class-12---Transcriptomics-and-RNA-Seq-R-workup_files/figure-commonmark/unnamed-chunk-12-1.png)

Now we need to find genes that were differentially expressed between
control and treated groups. We’re sticking with log2 transformed data.

Calculate log2 fold cahnge and add it to our `meancounts` data frame

``` r
# Make a log2FC column of data based on differences from the control to treated
meancounts$log2fc <- log2(meancounts[,"treated.mean"]/meancounts[,"control.mean"])
head(meancounts)
```

                    control.mean treated.mean      log2fc
    ENSG00000000003       900.75       658.00 -0.45303916
    ENSG00000000005         0.00         0.00         NaN
    ENSG00000000419       520.50       546.00  0.06900279
    ENSG00000000457       339.75       316.50 -0.10226805
    ENSG00000000460        97.25        78.75 -0.30441833
    ENSG00000000938         0.75         0.00        -Inf

We have a lot of NA’s in the data from genes with zero expression
resulting a division by 0. Need to filter those out.

> Q7. What is the purpose of the arr.ind argument in the which()
> function call above? Why would we then take the first column of the
> output and need to call the unique() function?

The `arr.ind` argument when set to `TRUE` tells the `which()` function
to read the vector as an array/matrix with both rows and columns instead
of a linear index. The first column extracts specifically the row
numbers of the genes to remove, and `unique()` is called to deduplicate
those row numbers so that genes with zeros in multiple samples are only
listed and removed once.

``` r
zero.vals <- which(meancounts[,1:2]==0, arr.ind=TRUE)

to.rm <- unique(zero.vals[,1])
mycounts <- meancounts[-to.rm,]
head(mycounts)
```

                    control.mean treated.mean      log2fc
    ENSG00000000003       900.75       658.00 -0.45303916
    ENSG00000000419       520.50       546.00  0.06900279
    ENSG00000000457       339.75       316.50 -0.10226805
    ENSG00000000460        97.25        78.75 -0.30441833
    ENSG00000000971      5219.00      6687.50  0.35769358
    ENSG00000001036      2327.00      1785.75 -0.38194109

> Q8. Using the up.ind vector above can you determine how many up
> regulated genes we have at the greater than 2 fc level?

``` r
# Return an index of TRUE/FALSE for every log2FC comparison to see if any are larger than 2
up.ind <- mycounts$log2fc > 2
# Sum the TRUE/FALSE statements since they are 1 and 0
sum(up.ind)
```

    [1] 250

> Q9. Using the down.ind vector above can you determine how many down
> regulated genes we have at the greater than 2 fc level?

``` r
# Return an index of TRUE/FALSE for every log2FC comparison to see if any are less than 2
down.ind <- mycounts$log2fc < (-2)
# Sum the TRUE/FALSE statements since they are 1 and 0
sum(down.ind)
```

    [1] 367

> Q10. Do you trust these results? Why or why not?

Not yet, since we have done any p-value or adjusted p-value analysis to
difference whether the difference between the control and treated is
statistically significant.

## Setting up for DESeq

Load DESeq2

``` r
library(DESeq2)
citation("DESeq2")
```

    To cite package 'DESeq2' in publications use:

      Love, M.I., Huber, W., Anders, S. Moderated estimation of fold change
      and dispersion for RNA-seq data with DESeq2 Genome Biology 15(12):550
      (2014)

    A BibTeX entry for LaTeX users is

      @Article{,
        title = {Moderated estimation of fold change and dispersion for RNA-seq data with DESeq2},
        author = {Michael I. Love and Wolfgang Huber and Simon Anders},
        year = {2014},
        journal = {Genome Biology},
        doi = {10.1186/s13059-014-0550-8},
        volume = {15},
        issue = {12},
        pages = {550},
      }

Import the data we’ll use

``` r
dds <- DESeqDataSetFromMatrix(countData=counts, 
                              colData=metadata, 
                              design=~dex)
```

    converting counts to integer mode

    Warning in DESeqDataSet(se, design = design, ignoreRank): some variables in
    design formula are characters, converting to factors

``` r
dds
```

    class: DESeqDataSet 
    dim: 38694 8 
    metadata(1): version
    assays(1): counts
    rownames(38694): ENSG00000000003 ENSG00000000005 ... ENSG00000283120
      ENSG00000283123
    rowData names(0):
    colnames(8): SRR1039508 SRR1039509 ... SRR1039520 SRR1039521
    colData names(4): id dex celltype geo_id

## PCA

Let’s do a PCA before using DESeq2. Before PCA, we need to apply the
recommended `vst()` for variance stabilizing transformation to normalize
the counts.

``` r
# Plot normalized PCA
vsd <- vst(dds, blind = FALSE)
# Instead of our usual plot(), DESeq2 comes with its own plot function
plotPCA(vsd, intgroup = c("dex"))
```

    using ntop=500 top features by variance

    Warning: `aes_string()` was deprecated in ggplot2 3.0.0.
    ℹ Please use tidy evaluation idioms with `aes()`.
    ℹ See also `vignette("ggplot2-in-packages")` for more information.
    ℹ The deprecated feature was likely used in the DESeq2 package.
      Please report the issue to the authors.

![](Class-12---Transcriptomics-and-RNA-Seq-R-workup_files/figure-commonmark/unnamed-chunk-19-1.png)

``` r
# But we can also do the normal ggplot2 plotting. First lets return the data to something ggplot2 can read
pcaData <- plotPCA(vsd, intgroup=c("dex"), returnData=TRUE)
```

    using ntop=500 top features by variance

``` r
head(pcaData)
```

                      PC1        PC2   group       name         id     dex celltype
    SRR1039508 -17.607922 -10.225252 control SRR1039508 SRR1039508 control   N61311
    SRR1039509   4.996738  -7.238117 treated SRR1039509 SRR1039509 treated   N61311
    SRR1039512  -5.474456  -8.113993 control SRR1039512 SRR1039512 control  N052611
    SRR1039513  18.912974  -6.226041 treated SRR1039513 SRR1039513 treated  N052611
    SRR1039516 -14.729173  16.252000 control SRR1039516 SRR1039516 control  N080611
    SRR1039517   7.279863  21.008034 treated SRR1039517 SRR1039517 treated  N080611
                   geo_id sizeFactor
    SRR1039508 GSM1275862  1.0193796
    SRR1039509 GSM1275863  0.9005653
    SRR1039512 GSM1275866  1.1784239
    SRR1039513 GSM1275867  0.6709854
    SRR1039516 GSM1275870  1.1731984
    SRR1039517 GSM1275871  1.3929361

``` r
# Calculate percent variance per PC for the plot axis labels
percentVar <- round(100 * attr(pcaData, "percentVar"))

# Now plot
ggplot(pcaData) +
  aes(x = PC1, y = PC2, color = dex) +
  geom_point(size =3) +
  xlab(paste0("PC1: ", percentVar[1], "% variance")) +
  ylab(paste0("PC2: ", percentVar[2], "% variance")) +
  coord_fixed() +
  theme_bw()
```

![](Class-12---Transcriptomics-and-RNA-Seq-R-workup_files/figure-commonmark/unnamed-chunk-20-1.png)

## DESeq Analysis (for real this time)

First we need to run our data through `DESeq()` to populate our data set
with additional variables like logFC.

``` r
# Doesn't work at first
# results(dds)

# So we need to run DESeq()
dds <- DESeq(dds)
```

    estimating size factors

    estimating dispersions

    gene-wise dispersion estimates

    mean-dispersion relationship

    final dispersion estimates

    fitting model and testing

``` r
# Now we see that the data frame has the genes, logFC, and statistical analysis
res <- as.data.frame(results(dds))
#View(res)
```

Genes with very low means likely are filtered out from statistical
testing to remove the burden of repetition as much as DESeq can, hence
why some genes have NA for p-value.

``` r
summary(res)
```

        baseMean         log2FoldChange        lfcSE             stat         
     Min.   :     0.00   Min.   :-6.0304   Min.   :0.0570   Min.   :-15.8944  
     1st Qu.:     0.00   1st Qu.:-0.4255   1st Qu.:0.1738   1st Qu.: -0.6427  
     Median :     1.11   Median :-0.0093   Median :0.4452   Median : -0.0274  
     Mean   :   570.20   Mean   :-0.0105   Mean   :1.1363   Mean   :  0.0452  
     3rd Qu.:   201.85   3rd Qu.: 0.3057   3rd Qu.:1.8484   3rd Qu.:  0.5933  
     Max.   :329280.36   Max.   : 8.9055   Max.   :3.5338   Max.   : 18.4220  
                         NA's   :13436     NA's   :13436    NA's   :13436     
         pvalue            padj       
     Min.   :0.0000   Min.   :0.0000  
     1st Qu.:0.1677   1st Qu.:0.2031  
     Median :0.5334   Median :0.6064  
     Mean   :0.4954   Mean   :0.5393  
     3rd Qu.:0.8001   3rd Qu.:0.8655  
     Max.   :0.9999   Max.   :0.9998  
     NA's   :13578    NA's   :23549   

We can be more stringent with our statistical analysis and allow for
more confident confirmations of differential expression (change the
alpha cutoff of our p-value)

``` r
# Alpha of 0.05, as is standard
res05 <- results(dds, alpha=0.05)
summary(res05)
```

    out of 25258 with nonzero total read count
    adjusted p-value < 0.05
    LFC > 0 (up)       : 1236, 4.9%
    LFC < 0 (down)     : 933, 3.7%
    outliers [1]       : 142, 0.56%
    low counts [2]     : 9033, 36%
    (mean count < 6)
    [1] see 'cooksCutoff' argument of ?results
    [2] see 'independentFiltering' argument of ?results

``` r
# Alpha of 0.01, tighter filter
res01 <- results(dds, alpha=0.01)
summary(res01)
```

    out of 25258 with nonzero total read count
    adjusted p-value < 0.01
    LFC > 0 (up)       : 850, 3.4%
    LFC < 0 (down)     : 581, 2.3%
    outliers [1]       : 142, 0.56%
    low counts [2]     : 9033, 36%
    (mean count < 6)
    [1] see 'cooksCutoff' argument of ?results
    [2] see 'independentFiltering' argument of ?results

## Adding Annotation Data

Having a bunch of ENSEMBL ID tags kinda sucks. Let’s annotate them with
more useful gene information.

``` r
library("AnnotationDbi")
```

    Attaching package: 'AnnotationDbi'

    The following object is masked from 'package:dplyr':

        select

``` r
library("org.Hs.eg.db")
```

``` r
# Let's see the various data sets that can be read from
columns(org.Hs.eg.db)
```

     [1] "ACCNUM"       "ALIAS"        "ENSEMBL"      "ENSEMBLPROT"  "ENSEMBLTRANS"
     [6] "ENTREZID"     "ENZYME"       "EVIDENCE"     "EVIDENCEALL"  "GENENAME"    
    [11] "GENETYPE"     "GO"           "GOALL"        "IPI"          "MAP"         
    [16] "OMIM"         "ONTOLOGY"     "ONTOLOGYALL"  "PATH"         "PFAM"        
    [21] "PMID"         "PROSITE"      "REFSEQ"       "SYMBOL"       "UCSCKG"      
    [26] "UNIPROT"     

Let’s use `mapIDs()` to append the annotated gene acronyms to our `res`
data set

``` r
res$symbol <- mapIds(org.Hs.eg.db,
                     keys=row.names(res), # Our genenames
                     keytype="ENSEMBL",   # The format of our genenames
                     column="SYMBOL",     # The new format we want to add
                     multiVals="first")
```

    'select()' returned 1:many mapping between keys and columns

``` r
head(res)
```

                       baseMean log2FoldChange     lfcSE       stat     pvalue
    ENSG00000000003 747.1941954    -0.35070302 0.1682457 -2.0844697 0.03711747
    ENSG00000000005   0.0000000             NA        NA         NA         NA
    ENSG00000000419 520.1341601     0.20610777 0.1010592  2.0394752 0.04140263
    ENSG00000000457 322.6648439     0.02452695 0.1451451  0.1689823 0.86581056
    ENSG00000000460  87.6826252    -0.14714205 0.2570073 -0.5725210 0.56696907
    ENSG00000000938   0.3191666    -1.73228897 3.4936010 -0.4958463 0.62000288
                         padj symbol
    ENSG00000000003 0.1630348 TSPAN6
    ENSG00000000005        NA   TNMD
    ENSG00000000419 0.1760317   DPM1
    ENSG00000000457 0.9616942  SCYL3
    ENSG00000000460 0.8158486  FIRRM
    ENSG00000000938        NA    FGR

> Q11. Run the mapIds() function two more times to add the Entrez ID and
> UniProt accession and GENENAME as new columns called
> res$entrez, res$uniprot and res\$genename.

``` r
# Basically the same as before, just replace keytype and column with the correct database
res$entrez <- mapIds(org.Hs.eg.db,
                     keys=row.names(res),
                     column="ENTREZID",
                     keytype="ENSEMBL",
                     multiVals="first")
```

    'select()' returned 1:many mapping between keys and columns

``` r
res$uniprot <- mapIds(org.Hs.eg.db,
                     keys=row.names(res),
                     column="UNIPROT",
                     keytype="ENSEMBL",
                     multiVals="first")
```

    'select()' returned 1:many mapping between keys and columns

``` r
res$genename <- mapIds(org.Hs.eg.db,
                     keys=row.names(res),
                     column="GENENAME",
                     keytype="ENSEMBL",
                     multiVals="first")
```

    'select()' returned 1:many mapping between keys and columns

``` r
head(res)
```

                       baseMean log2FoldChange     lfcSE       stat     pvalue
    ENSG00000000003 747.1941954    -0.35070302 0.1682457 -2.0844697 0.03711747
    ENSG00000000005   0.0000000             NA        NA         NA         NA
    ENSG00000000419 520.1341601     0.20610777 0.1010592  2.0394752 0.04140263
    ENSG00000000457 322.6648439     0.02452695 0.1451451  0.1689823 0.86581056
    ENSG00000000460  87.6826252    -0.14714205 0.2570073 -0.5725210 0.56696907
    ENSG00000000938   0.3191666    -1.73228897 3.4936010 -0.4958463 0.62000288
                         padj symbol entrez    uniprot
    ENSG00000000003 0.1630348 TSPAN6   7105 A0A087WYV6
    ENSG00000000005        NA   TNMD  64102     Q9H2S6
    ENSG00000000419 0.1760317   DPM1   8813     H0Y368
    ENSG00000000457 0.9616942  SCYL3  57147     X6RHX1
    ENSG00000000460 0.8158486  FIRRM  55732     A6NFP1
    ENSG00000000938        NA    FGR   2268     B7Z6W7
                                                                       genename
    ENSG00000000003                                               tetraspanin 6
    ENSG00000000005                                                 tenomodulin
    ENSG00000000419 dolichyl-phosphate mannosyltransferase subunit 1, catalytic
    ENSG00000000457                                    SCY1 like pseudokinase 3
    ENSG00000000460   FIGNL1 interacting regulator of recombination and mitosis
    ENSG00000000938              FGR proto-oncogene, Src family tyrosine kinase

Let’s reorder the data by significance

``` r
ord <- order( res$padj )
#V Now ordered from lowest adjusted p-value to highest
head(res[ord,])
```

                      baseMean log2FoldChange      lfcSE      stat       pvalue
    ENSG00000152583   954.7709       4.368359 0.23712679  18.42204 8.744898e-76
    ENSG00000179094   743.2527       2.863889 0.17556931  16.31201 8.107836e-60
    ENSG00000116584  2277.9135      -1.034701 0.06509844 -15.89440 6.928546e-57
    ENSG00000189221  2383.7537       3.341544 0.21240579  15.73189 9.144326e-56
    ENSG00000120129  3440.7038       2.965211 0.20369513  14.55710 5.264243e-48
    ENSG00000148175 13493.9204       1.427168 0.10038904  14.21638 7.251278e-46
                            padj  symbol entrez    uniprot
    ENSG00000152583 1.324415e-71 SPARCL1   8404     B4E2Z0
    ENSG00000179094 6.139658e-56    PER1   5187     A2I2P6
    ENSG00000116584 3.497761e-53 ARHGEF2   9181 A0A8Q3SIN5
    ENSG00000189221 3.462270e-52    MAOA   4128     B4DF46
    ENSG00000120129 1.594539e-44   DUSP1   1843     B4DRR4
    ENSG00000148175 1.830344e-42    STOM   2040     F8VSL7
                                                        genename
    ENSG00000152583                                 SPARC like 1
    ENSG00000179094                 period circadian regulator 1
    ENSG00000116584 Rho/Rac guanine nucleotide exchange factor 2
    ENSG00000189221                          monoamine oxidase A
    ENSG00000120129               dual specificity phosphatase 1
    ENSG00000148175                                     stomatin

Let’s write our results into a .csv (find it in the project folder)

``` r
write.csv(res[ord,], "deseq_results.csv")
```

## Data visualization

Omics datasets are usually visualized as a volcano plot, with fold
change on the X and p-value on the Y.

``` r
plot( res$log2FoldChange,  -log(res$padj), 
      xlab="Log2(FoldChange)",
      ylab="-Log(P-value)")
```

![](Class-12---Transcriptomics-and-RNA-Seq-R-workup_files/figure-commonmark/unnamed-chunk-30-1.png)

We can use the abline() function to mark the LogFC and p-value
thresholds

``` r
plot( res$log2FoldChange,  -log(res$padj), 
 ylab="-Log(P-value)", xlab="Log2(FoldChange)")

# Add cut offs at LogFC +/- 2 and p-value 0.05
abline(v=c(-2,2), col="darkgray", lty=2)
abline(h=-log(0.05), col="darkgray", lty=2)
```

![](Class-12---Transcriptomics-and-RNA-Seq-R-workup_files/figure-commonmark/unnamed-chunk-31-1.png)

Now let’s color significantly differentiated genes in the scatterplot.

``` r
# Setup our custom point color vector 
mycols <- rep("gray", nrow(res))
mycols[ abs(res$log2FoldChange) > 2 ]  <- "red" 

inds <- (res$padj < 0.01) & (abs(res$log2FoldChange) > 2 )
mycols[ inds ] <- "blue"

# Volcano plot with custom colors 
plot( res$log2FoldChange,  -log(res$padj), 
 col=mycols, ylab="-Log(P-value)", xlab="Log2(FoldChange)" )

# Cut-off lines
abline(v=c(-2,2), col="gray", lty=2)
abline(h=-log(0.1), col="gray", lty=2)
```

![](Class-12---Transcriptomics-and-RNA-Seq-R-workup_files/figure-commonmark/unnamed-chunk-32-1.png)

But we can do better

``` r
# EnhancedVolcano requires ggrepel to load first
library(ggrepel)
library(EnhancedVolcano)

x <- as.data.frame(res)

EnhancedVolcano(x,
    lab = x$symbol,
    x = 'log2FoldChange',
    y = 'pvalue')
```

    Warning: Using `size` aesthetic for lines was deprecated in ggplot2 3.4.0.
    ℹ Please use `linewidth` instead.
    ℹ The deprecated feature was likely used in the EnhancedVolcano package.
      Please report the issue to the authors.

    Warning: The `size` argument of `element_line()` is deprecated as of ggplot2 3.4.0.
    ℹ Please use the `linewidth` argument instead.
    ℹ The deprecated feature was likely used in the EnhancedVolcano package.
      Please report the issue to the authors.

![](Class-12---Transcriptomics-and-RNA-Seq-R-workup_files/figure-commonmark/unnamed-chunk-33-1.png)

## Pathway Analysis

``` r
library(pathview)
```

    ##############################################################################
    Pathview is an open source software package distributed under GNU General
    Public License version 3 (GPLv3). Details of GPLv3 is available at
    http://www.gnu.org/licenses/gpl-3.0.html. Particullary, users are required to
    formally cite the original Pathview paper (not just mention it) in publications
    or products. For details, do citation("pathview") within R.

    The pathview downloads and uses KEGG data. Non-academic uses may require a KEGG
    license agreement (details at http://www.kegg.jp/kegg/legal.html).
    ##############################################################################

``` r
library(gage)
```

``` r
library(gageData)

data(kegg.sets.hs)

# Examine the first 2 pathways in this kegg set for humans
head(kegg.sets.hs, 2)
```

    $`hsa00232 Caffeine metabolism`
    [1] "10"   "1544" "1548" "1549" "1553" "7498" "9"   

    $`hsa00983 Drug metabolism - other enzymes`
     [1] "10"     "1066"   "10720"  "10941"  "151531" "1548"   "1549"   "1551"  
     [9] "1553"   "1576"   "1577"   "1806"   "1807"   "1890"   "221223" "2990"  
    [17] "3251"   "3614"   "3615"   "3704"   "51733"  "54490"  "54575"  "54576" 
    [25] "54577"  "54578"  "54579"  "54600"  "54657"  "54658"  "54659"  "54963" 
    [33] "574537" "64816"  "7083"   "7084"   "7172"   "7363"   "7364"   "7365"  
    [41] "7366"   "7367"   "7371"   "7372"   "7378"   "7498"   "79799"  "83549" 
    [49] "8824"   "8833"   "9"      "978"   

Let’s extract the fold changes that we mapped to annotated genes earlier
to apply to our gene set enrichment analysis

``` r
foldchanges = res$log2FoldChange
names(foldchanges) = res$entrez
head(foldchanges)
```

           7105       64102        8813       57147       55732        2268 
    -0.35070302          NA  0.20610777  0.02452695 -0.14714205 -1.73228897 

Run gage analysis

``` r
# Get the results
keggres = gage(foldchanges, gsets=kegg.sets.hs)

# Organization of enrichment analysis
attributes(keggres)
```

    $names
    [1] "greater" "less"    "stats"  

``` r
# Look at the first three down (less) pathways
head(keggres$less, 3)
```

                                          p.geomean stat.mean        p.val
    hsa05332 Graft-versus-host disease 0.0004250461 -3.473346 0.0004250461
    hsa04940 Type I diabetes mellitus  0.0017820293 -3.002352 0.0017820293
    hsa05310 Asthma                    0.0020045888 -3.009050 0.0020045888
                                            q.val set.size         exp1
    hsa05332 Graft-versus-host disease 0.09053483       40 0.0004250461
    hsa04940 Type I diabetes mellitus  0.14232581       42 0.0017820293
    hsa05310 Asthma                    0.14232581       29 0.0020045888

``` r
# Let's generate a png of this pathway in a schematic form
# pathview(gene.data=foldchanges, pathway.id="hsa05310")

# We can do a PDF too
# pathview(gene.data=foldchanges, pathway.id="hsa05310", kegg.native=FALSE)
```

Pathway image(Pathway)\[hsa05310.pathview.png\]
