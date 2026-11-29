--liquibase formatted sql

/* Changeset 1: estrutura da tabela.
   Sem REFERENCES para distros/usuarios: são dados de OUTROS serviços,
   guardados aqui apenas como referência (id/e-mail), sem FK. */
--changeset helen:001-create-testes
CREATE TABLE testes (
  id            SERIAL PRIMARY KEY,
  id_distro     INT  NOT NULL,
  email_usuario TEXT NOT NULL,
  nota          INT  NOT NULL DEFAULT 0,
  comentario    TEXT NOT NULL DEFAULT '',
  ambiente      TEXT NOT NULL DEFAULT '',
  versao        TEXT NOT NULL DEFAULT '',
  data          TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

/* Changeset 2: carga inicial (o conteúdo do antigo recursos/jsons/testes.json) */
--changeset helen:002-seed-testes
INSERT INTO testes (id, id_distro, email_usuario, nota, comentario, ambiente, versao, data) VALUES
(1, 1, 'linus.pinguim@distrohopper.com', 4, 'Instalação rápida e tudo funcionou de primeira, inclusive o Wi-Fi. Achei o GNOME um pouco pesado no meu notebook antigo, mas no geral é ótima para quem está começando.', 'GNOME', '24.04 LTS', '2026-08-15T14:30:00-0300'),
(2, 4, 'tuxa.silva@distrohopper.com', 5, 'Foi a mais fácil de usar até agora. O Cinnamon lembra bastante o Windows e os codecs já vêm instalados. Pretendo deixar como sistema principal.', 'Cinnamon', '22', '2026-09-02T20:10:00-0300'),
(3, 5, 'linus.pinguim@distrohopper.com', 3, 'Aprendi muito seguindo a Arch Wiki, mas demorei bastante para chegar a um sistema usável. Vale a experiência, só não para quem tem pressa.', 'KDE Plasma', 'Rolling release', '2026-09-20T09:45:00-0300'),
(4, 3, 'tuxa.silva@distrohopper.com', 4, 'Sistema bem atualizado e organizado. Usei a versão com KDE e gostei do desempenho, mas precisei instalar os codecs por conta própria.', 'KDE Plasma', '43', '2026-10-05T18:20:00-0300');

/* Como os ids 1..4 foram inseridos manualmente, ajustamos a sequência
   para o próximo INSERT automático começar em 5 (sem colisão de PK) */
SELECT setval('testes_id_seq', 4);
