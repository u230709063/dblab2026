SELECT * FROM proteins;

EXPLAIN SELECT * FROM proteins WHERE pid LIKE 'STH%';

CREATE INDEX idx1 ON proteins(pid);
ALTER TABLE proteins DROP INDEX idx1;

CREATE UNIQUE INDEX idx2 ON proteins(accession);
DROP INDEX idx2 ON proteins;

CREATE UNIQUE INDEX idx3 ON proteins(accession, pid);

ALTER TABLE proteins ADD CONSTRAINT acc_pk PRIMARY KEY (accession);
SHOW INDEX FROM proteins;