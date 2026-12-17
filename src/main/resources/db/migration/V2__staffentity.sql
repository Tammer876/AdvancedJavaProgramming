CREATE TABLE staff
(
    id          BIGINT AUTO_INCREMENT NOT NULL,
    name        VARCHAR(255)          NOT NULL,
    permissions TINYINT               NOT NULL,
    CONSTRAINT pk_staff PRIMARY KEY (id)
);

ALTER TABLE staff
    ADD CONSTRAINT uc_staff_name UNIQUE (name);
CREATE INDEX idx_staff_name ON staff (name);