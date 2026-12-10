CREATE TABLE produkty (
    id    serial PRIMARY KEY,
    nazwa text NOT NULL,
    cena  numeric(10,2) NOT NULL
);
INSERT INTO produkty (nazwa, cena) VALUES
    ('Kubek', 25.00),
    ('Koszulka', 59.90),
    ('Naklejka', 4.50);
