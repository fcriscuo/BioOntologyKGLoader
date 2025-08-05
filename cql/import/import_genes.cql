// Import genes from CSV file
LOAD CSV WITH HEADERS FROM 'file:///genes.csv' AS row
CREATE (g:Gene {
    id: row.gene_id,
    symbol: row.gene_symbol,
    name: row.gene_name,
    chromosome: row.chromosome,
    start_position: toInteger(row.start_pos),
    end_position: toInteger(row.end_pos),
    strand: row.strand,
    biotype: row.biotype
});
