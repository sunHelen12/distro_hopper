--liquibase formatted sql

/* Changeset 1: estrutura da tabela */
--changeset helen:001-create-usuarios
CREATE TABLE usuarios (
  email TEXT PRIMARY KEY,
  nome  TEXT NOT NULL
);

/* Changeset 2: carga inicial (as contas que antes ficavam fixas no autenticador.dart) */
--changeset helen:002-seed-usuarios
INSERT INTO usuarios (email, nome) VALUES
  ('linus.pinguim@distrohopper.com', 'Linus Pinguim'),
  ('tuxa.silva@distrohopper.com', 'Tuxa Silva');
