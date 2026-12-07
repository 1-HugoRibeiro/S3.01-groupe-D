#!/usr/bin/env bash
set -euo pipefail

source scripts/_import_common.sh

echo "Importation des œuvres IMDb..."
debut=$(date +%s)

awk_code='NR > 1 { print }'

sql="
LOAD DATA LOCAL INFILE '__FILE__'
INTO TABLE Oeuvre
CHARACTER SET utf8mb4
FIELDS TERMINATED BY '\t'
ESCAPED BY ''
LINES TERMINATED BY '\n'
(@tconst, @titleType, @primaryTitle, @originalTitle,
 @isAdult, @startYear, @endYear, @runtimeMinutes, @genres)
SET
 tconst = @tconst,
 titleType = @titleType,
 primaryTitle = @primaryTitle,
 originalTitle = NULLIF(@originalTitle, CHAR(92,78)),
 isAdult = NULLIF(@isAdult, CHAR(92,78)),
 startYear = NULLIF(@startYear, CHAR(92,78)),
 endYear = NULLIF(@endYear, CHAR(92,78)),
 runtimeMinutes = NULLIF(@runtimeMinutes, CHAR(92,78));
"

imdb_import "title.basics.tsv.gz" "$awk_code" "$sql"

fin=$(date +%s)
echo "Œuvres importées en $((fin - debut)) secondes."
