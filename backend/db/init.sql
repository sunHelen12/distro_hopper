-- O Postgres só cria os bancos vazios.
-- Quem cria as tabelas e popula cada banco é o PRÓPRIO serviço,
-- via Liquibase, na primeira subida (database per service).
CREATE DATABASE distros_db;
CREATE DATABASE testes_db;
CREATE DATABASE usuarios_db;
