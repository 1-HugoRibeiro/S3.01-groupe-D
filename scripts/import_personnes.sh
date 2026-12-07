#!/usr/bin/env bash
set -euo pipefail

source scripts/_import_common.sh

echo "Importation des personnes IMDb..."
debut=$(date +%s)

awk_code='NR > 1 { print }'

sql="
LOAD DATA LOCAL INFILE '__FILE__'
INTO TABLE Personne
CHARACTER SET utf8mb4
FIELDS TERMINATED BY '\t'
ESCAPED BY ''
LINES TERMINATED BY '\n'
(@nconst, @primaryName, @birthYear, @deathYear,
 @primaryProfession, @knownForTitles)
SET
 nconst = @nconst,
 primaryName = @primaryName,
 birthYear = NULLIF(@birthYear, CHAR(92,78)),
 deathYear = NULLIF(@deathYear, CHAR(92,78));
"

imdb_import "name.basics.tsv.gz" "$awk_code" "$sql"

fin=$(date +%s)
echo "Personnes importées en $((fin - debut)) secondes."
