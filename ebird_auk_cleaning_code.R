library(auk)
library(tidyverse)

auk_set_awk_path("C:/cygwin64/bin/gawk.exe", overwrite = TRUE)


#setup ebird account and acquire API 
#download data from ebird, unzip x2, and store it on t-drive. 
#run this code to filter out the wanted species



ebd_dir <- "T:/lab-white-ernest/alexanderblochel/ebd_relFeb-2026/ebd_relFeb-2026/"
f_in <- file.path(ebd_dir, "ebd_relFeb-2026.txt")

species_list <- c(
  "grbher3",  # Great Blue Heron
  "greegr",   # Great Egret
  "rosspo1",  # Roseate Spoonbill
  "snoegr",   # Snowy Egret
  "woosto",   # Wood Stork
  "whiibi"    # White Ibis
)
# 
dir.create("data", showWarnings = FALSE)

for (species in species_list) {
  file_name <- tolower(gsub(" ", "_", species))
  
  cat("\n========================================\n")
  cat("Starting:", species, "\n")
  cat("Time:", format(Sys.time(), "%H:%M:%S"), "\n")
  cat("========================================\n")
  
  # Build filter step by step (no pipes)
  ebd <- auk_ebd(f_in)
  ebd <- auk_species(ebd, species = species)
  ebd <- auk_country(ebd, country = "United States")
  
  # Filter
  out_file <- paste0("data/ebd_filtered_", file_name, ".txt")
  ebd_filtered <- auk_filter(ebd, file = out_file, overwrite = TRUE)
  
  # Read
  ebird_data <- read_ebd(ebd_filtered)
  
  saveRDS(ebird_data, paste0("data/", file_name, "_us.rds"))
  
  cat("\n Completed:", species, "\n")
  cat("  Observations:", nrow(ebird_data), "\n\n")
  
  gc()
}

cat("\n All species downloaded!\n")
cat("Time:", format(Sys.time(), "%H:%M:%S"), "\n")




#might be a faster way of doing this.... 
