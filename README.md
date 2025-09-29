Greetings, integron enthusiasts!!

This custom R function will automatically differentiate integron structures according to a distance cutoff (in bp) provided by the user and an annotation tsv file, preferentially obtained from [IntegronFinder](https://doi.org/10.3390/microorganisms10040700). IntegronFinder allows to control the --distance-thresh for an *attC* site to be considered part of the same integron, but the distance considered is between the integrase genes and each *attC* site.

integronParser will go sequence by sequence, and calculated the distance between consecutive features (genes, *attC*, ...) sequentially. When the distance is superior to the cut.off a new integron is listed in the output. For this reasons, the annotation file should only contain integron-related features and the rows should be organized by their position (pos_beg and pos_end).

# Integron parser function

## Arguments required for usage
- **file.path:** path to the annotation file (mandatory).
- **cut.off:** distance in base pairs (bp) from which annotated genes (and other structures, such as *attC* sites) should be considered separate integrons.

## Input
If the annotation is provided by another software, the input requires the following columns:
- ID_replicon: the sequence ID;
- pos_beg: sequence position where a feature begins;
- pos_end: sequence position where a feature ends;
- strand: in which strand is encoded a feature.

## Warning
This function was developed to use in linear sequences (e.g., draft genomes and sequences obtained from amplicon sequencing). For complete genomes (circular sequences), the integron numbering should be confirmed if close to the beggining or end of the replicons.
