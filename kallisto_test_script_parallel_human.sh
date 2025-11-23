
#!/bin/bash
mkdir Test-Output
find . -name "*_1.fq.gz" -print0 | xargs -0 -P 8 -n 1 bash -c '

R1="$1"
READ1_SUFFIX="_1.fq.gz"
R2="${R1/_1.fq.gz/_2.fq.gz}"
OUTPUT="Test-Output"
SAMPLE_ID=$(basename "$R1" "$READ1_SUFFIX")

kallisto quant -i ~/Ref_Genomes/Human_Kallisto_Updated/index.idx -o "$OUTPUT/$SAMPLE_ID"_abundance -b 0 --rf-stranded --plaintext "$R1" "$R2"
' {}
