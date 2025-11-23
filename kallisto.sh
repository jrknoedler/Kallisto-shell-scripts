#!/bin/bash

# --- User-defined variables ---
INDEX="/path/to/your/transcripts.idx" # Path to your kallisto index
OUTPUT_DIR="./kallisto_output"       # Directory to store results
READ1_SUFFIX="R1_001.fastq.gz"       # Suffix for the first read file
READ2_SUFFIX="R2_001.fastq.gz"       # Suffix for the second read file

# --- End of user-defined variables ---

# Create output directory if it doesn't exist
mkdir -p "$OUTPUT_DIR"

# Find all R1 files and loop through them
for R1_FILE in *"$READ1_SUFFIX"; do
  # Extract the sample ID by removing the suffix
  SAMPLE_ID=$(basename "$R1_FILE" "$READ1_SUFFIX")

  # Construct the corresponding R2 file name
  R2_FILE="${SAMPLE_ID}${READ2_SUFFIX}"

  # Check if the R2 file exists
  if [[ -f "$R2_FILE" ]]; then
    echo "Running Kallisto for sample: $SAMPLE_ID"
    echo "  R1: $R1_FILE"
    echo "  R2: $R2_FILE"

    # Run kallisto quant
    kallisto quant \
      -i "$INDEX" \
      -o "$OUTPUT_DIR/$SAMPLE_ID" \
      -t 8 \
      -b 100 \
      --rf-stranded \
      "$R1_FILE" \
      "$R2_FILE"

    echo "Finished Kallisto for sample: $SAMPLE_ID"
  else
    echo "Warning: R2 file not found for sample $SAMPLE_ID ($R2_FILE). Skipping."
  fi
done

echo "All Kallisto runs completed."
