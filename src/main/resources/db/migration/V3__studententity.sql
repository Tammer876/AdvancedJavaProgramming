CREATE TABLE students
(
    id                BIGINT AUTO_INCREMENT NOT NULL,
    name              VARCHAR(255)          NOT NULL,
    reservation_limit INT                   NOT NULL,
    reservation_count INT                   NOT NULL,
    CONSTRAINT pk_students PRIMARY KEY (id)
);

ALTER TABLE students
    ADD CONSTRAINT uc_students_name UNIQUE (name);
CREATE INDEX idx_students_name ON students (name);