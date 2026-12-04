# Class 11 - Alphafold
Caesar De La Fuente

## Background

We ran Alphafold2 from
[colabfold](%22https://colab.research.google.com/github/sokrypton/ColabFold/blob/main/AlphaFold2.ipynb#scrollTo=kOblAo-xetgx%22)

We will:

1.  Read all model files from Alphafold2
2.  Calculate RMSD between all models
3.  Calculate RMSF between all residues of models
4.  Examine AlphaFold2 scores of pLDDT and PAE
5.  Calculate residue conservation scores for all residues

## HIV-Pr Monomer

We get a zip archive file from colabfold that I unzipped into the
project directory.

### 1. Input all models from Alphafold

``` r
model_dir <- "HIVProteasemonomer_94b5b/"
```

``` r
#Preview the 21 files in a list
list.files(model_dir)
```

     [1] "cite.bibtex"                                                                    
     [2] "config.json"                                                                    
     [3] "HIVProteasemonomer_94b5b.a3m"                                                   
     [4] "HIVProteasemonomer_94b5b.csv"                                                   
     [5] "HIVProteasemonomer_94b5b.done.txt"                                              
     [6] "HIVProteasemonomer_94b5b_coverage.png"                                          
     [7] "HIVProteasemonomer_94b5b_env"                                                   
     [8] "HIVProteasemonomer_94b5b_pae.png"                                               
     [9] "HIVProteasemonomer_94b5b_plddt.png"                                             
    [10] "HIVProteasemonomer_94b5b_predicted_aligned_error_v1.json"                       
    [11] "HIVProteasemonomer_94b5b_scores_rank_001_alphafold2_ptm_model_4_seed_000.json"  
    [12] "HIVProteasemonomer_94b5b_scores_rank_002_alphafold2_ptm_model_5_seed_000.json"  
    [13] "HIVProteasemonomer_94b5b_scores_rank_003_alphafold2_ptm_model_3_seed_000.json"  
    [14] "HIVProteasemonomer_94b5b_scores_rank_004_alphafold2_ptm_model_1_seed_000.json"  
    [15] "HIVProteasemonomer_94b5b_scores_rank_005_alphafold2_ptm_model_2_seed_000.json"  
    [16] "HIVProteasemonomer_94b5b_unrelaxed_rank_001_alphafold2_ptm_model_4_seed_000.pdb"
    [17] "HIVProteasemonomer_94b5b_unrelaxed_rank_002_alphafold2_ptm_model_5_seed_000.pdb"
    [18] "HIVProteasemonomer_94b5b_unrelaxed_rank_003_alphafold2_ptm_model_3_seed_000.pdb"
    [19] "HIVProteasemonomer_94b5b_unrelaxed_rank_004_alphafold2_ptm_model_1_seed_000.pdb"
    [20] "HIVProteasemonomer_94b5b_unrelaxed_rank_005_alphafold2_ptm_model_2_seed_000.pdb"
    [21] "log.txt"                                                                        

``` r
#Preview the files that are pdb files
list.files(model_dir, pattern= ".pdb")
```

    [1] "HIVProteasemonomer_94b5b_unrelaxed_rank_001_alphafold2_ptm_model_4_seed_000.pdb"
    [2] "HIVProteasemonomer_94b5b_unrelaxed_rank_002_alphafold2_ptm_model_5_seed_000.pdb"
    [3] "HIVProteasemonomer_94b5b_unrelaxed_rank_003_alphafold2_ptm_model_3_seed_000.pdb"
    [4] "HIVProteasemonomer_94b5b_unrelaxed_rank_004_alphafold2_ptm_model_1_seed_000.pdb"
    [5] "HIVProteasemonomer_94b5b_unrelaxed_rank_005_alphafold2_ptm_model_2_seed_000.pdb"

``` r
#Preview the files that are pdb files with full directory pathway
pdb_files <- list.files(model_dir, pattern= ".pdb", full.names = T)
```

``` r
library(bio3d)
library(bio3dview)
library(pheatmap)

pdbs <- pdbaln(pdb_files, exefile = "msa", fit = T)
```

    Reading PDB files:
    HIVProteasemonomer_94b5b/HIVProteasemonomer_94b5b_unrelaxed_rank_001_alphafold2_ptm_model_4_seed_000.pdb
    HIVProteasemonomer_94b5b/HIVProteasemonomer_94b5b_unrelaxed_rank_002_alphafold2_ptm_model_5_seed_000.pdb
    HIVProteasemonomer_94b5b/HIVProteasemonomer_94b5b_unrelaxed_rank_003_alphafold2_ptm_model_3_seed_000.pdb
    HIVProteasemonomer_94b5b/HIVProteasemonomer_94b5b_unrelaxed_rank_004_alphafold2_ptm_model_1_seed_000.pdb
    HIVProteasemonomer_94b5b/HIVProteasemonomer_94b5b_unrelaxed_rank_005_alphafold2_ptm_model_2_seed_000.pdb
    .....

    Extracting sequences

    pdb/seq: 1   name: HIVProteasemonomer_94b5b/HIVProteasemonomer_94b5b_unrelaxed_rank_001_alphafold2_ptm_model_4_seed_000.pdb 
    pdb/seq: 2   name: HIVProteasemonomer_94b5b/HIVProteasemonomer_94b5b_unrelaxed_rank_002_alphafold2_ptm_model_5_seed_000.pdb 
    pdb/seq: 3   name: HIVProteasemonomer_94b5b/HIVProteasemonomer_94b5b_unrelaxed_rank_003_alphafold2_ptm_model_3_seed_000.pdb 
    pdb/seq: 4   name: HIVProteasemonomer_94b5b/HIVProteasemonomer_94b5b_unrelaxed_rank_004_alphafold2_ptm_model_1_seed_000.pdb 
    pdb/seq: 5   name: HIVProteasemonomer_94b5b/HIVProteasemonomer_94b5b_unrelaxed_rank_005_alphafold2_ptm_model_2_seed_000.pdb 

### 2. RMSD

``` r
rd <- rmsd(pdbs)
```

    Warning in rmsd(pdbs): No indices provided, using the 99 non NA positions

``` r
colnames(rd) <- paste0("m", 1:5)
rownames(rd) <- paste0("m", 1:5)

pheatmap(rd)
```

![](Class-11-Alphafold-R_files/figure-commonmark/unnamed-chunk-4-1.png)

### 3. RMSF per residue

``` r
rf <- rmsf(pdbs$xyz)

plot(rf, typ = "h")
```

![](Class-11-Alphafold-R_files/figure-commonmark/unnamed-chunk-5-1.png)

``` r
plot(pdbs$b[1,], typ = "l") +
  points(pdbs$b[2,], typ = "l", col = "red") +
  points(pdbs$b[3,], typ = "l", col = "blue") +
  points(pdbs$b[4,], typ = "l", col = "purple") +
  points(pdbs$b[5,], typ = "l", col = "green")
```

![](Class-11-Alphafold-R_files/figure-commonmark/unnamed-chunk-6-1.png)

    integer(0)

### 4. pLDDT and PAE

### 5. Score residue conservation

``` r
aln_file <- list.files(model_dir, pattern = ".a3m", full.names = T)
```

``` r
aln <- read.fasta(aln_file, to.upper = T)
```

    [1] " ** Duplicated sequence id's: 101 **"

Score every column of the alignment and gives a numeric score for how
conserved that column is

``` r
s <- conserv(aln)
```

``` r
plot(s, typ = "h")
```

![](Class-11-Alphafold-R_files/figure-commonmark/unnamed-chunk-10-1.png)

``` r
consensus(aln, cutoff = 0.9)$seq
```

      [1] "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-"
     [19] "-" "-" "-" "-" "-" "-" "D" "T" "G" "A" "-" "-" "-" "-" "-" "-" "-" "-"
     [37] "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-"
     [55] "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-"
     [73] "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-"
     [91] "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-"
    [109] "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-"
    [127] "-" "-" "-" "-" "-" "-"

``` r
#library(bio3dview)

#view.pdbs(pdbs, colorScheme = "bfactor")
```
