CREATE TABLE items
(
    id   BIGINT AUTO_INCREMENT NOT NULL,
    name VARCHAR(255)          NOT NULL,
    type SMALLINT              NOT NULL,
    CONSTRAINT pk_items PRIMARY KEY (id)
);

ALTER TABLE items
    ADD CONSTRAINT uc_items_name UNIQUE (name);
CREATE INDEX idx_items_name ON items (name);
CREATE INDEX idx_items_type ON items (type);