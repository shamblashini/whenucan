-- The landing page shows how many groups exist. Counting the table would cost one row read per
-- group on every visit, so triggers keep the total here and a visit costs one row read.
-- Foreign key cascades fire these triggers too, so deleting an account is counted.
CREATE TABLE group_total (
  id  INTEGER PRIMARY KEY CHECK (id = 1),
  n   INTEGER NOT NULL
);
INSERT INTO group_total (id, n) SELECT 1, COUNT(*) FROM groups;

CREATE TRIGGER group_total_insert AFTER INSERT ON groups
BEGIN
  UPDATE group_total SET n = n + 1;
END;

CREATE TRIGGER group_total_delete AFTER DELETE ON groups
BEGIN
  UPDATE group_total SET n = n - 1;
END;
