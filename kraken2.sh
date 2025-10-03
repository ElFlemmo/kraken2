DB="/data/kraken2_db"
THREADS=48
OUTDIR="kraken2_out"
mkdir -p "$OUTDIR"

for fasta in *.fa *.fasta *.fna *.ffn *.faa; do
  sample=${fasta%%.*}     
  kraken2 \
    --db "$DB" \
    --threads "$THREADS" \
    --report "$OUTDIR/${sample}.kraken2.report.txt" \
    --output "$OUTDIR/${sample}.kraken2.assignments.tsv" \
    --use-names \
    --classified-out "$OUTDIR/${sample}.classified#.fa" \
    --unclassified-out "$OUTDIR/${sample}.unclassified#.fa" \
    "$fasta"
done