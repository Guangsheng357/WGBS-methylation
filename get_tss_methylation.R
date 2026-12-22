suppressPackageStartupMessages({
  library(methylKit)      # v1.16.0
  library(rtracklayer)
  library(data.table)
  library(dplyr)
})

get_tss_methylation <- function(infiles, outfile) {
  
  require(methylKit)
  
  bismark_results <- methRead(infiles[1],
    sample.id=sub(".*/(([^_]+_[^_]+_[^_]+))_.*", "\\1", infiles[1]),
    assembly='cow',
    pipeline='bismarkCytosineReport',
    mincov = 1,
    context='CpG')
  
  tss_ranges <- rtracklayer::import(infiles[2])
  strand(tss_ranges) <- '*'
  
  region_counts <- regionCounts(bismark_results, tss_ranges)
  
  merged_dataframe <- tss_ranges %>%
    as.data.frame %>%
    dplyr::rename('chr'='seqnames') %>%
    left_join(region_counts, by=c('chr', 'start', 'end', 'strand')) %>%
    mutate(percent_methylation=numCs/(numCs+numTs)) %>%
    dplyr::select(-score)
  
  fwrite(merged_dataframe, file=outfile, sep='\t')
}
