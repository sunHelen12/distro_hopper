--liquibase formatted sql

/* Changeset 1: estrutura da tabela */
--changeset helen:001-create-distros
CREATE TABLE distros (
  id        SERIAL PRIMARY KEY,
  nome      TEXT NOT NULL,
  descricao TEXT NOT NULL,
  base      TEXT NOT NULL,
  ano       INT  NOT NULL,
  site      TEXT NOT NULL,
  logo      TEXT NOT NULL,
  imagens   TEXT[] NOT NULL
);

/* Changeset 2: carga inicial (o conteúdo do antigo recursos/jsons/distros.json) */
--changeset helen:002-seed-distros
INSERT INTO distros (id, nome, descricao, base, ano, site, logo, imagens) VALUES
(1, 'Ubuntu', 'Uma das distribuições mais populares do mundo, mantida pela Canonical. Tem lançamentos a cada seis meses e versões LTS com cinco anos de suporte. É uma ótima porta de entrada para quem está começando no Linux.', 'Debian', 2004, 'https://ubuntu.com/', 'ubuntu.png', ARRAY['ubuntu0.png','ubuntu1.png']),
(2, 'Debian', 'Um dos projetos mais antigos e respeitados do Linux, mantida por uma comunidade de voluntários. Conhecida pela estabilidade e pelo enorme repositório de pacotes. Serve de base para muitas outras distros.', 'Independente', 1993, 'https://www.debian.org/', 'debian.png', ARRAY['debian0.png','debian1.png']),
(3, 'Fedora', 'Distribuição apoiada pela Red Hat, que traz as tecnologias mais recentes do ecossistema Linux. Tem lançamentos frequentes e foco em software livre. Muito usada por desenvolvedores.', 'Independente', 2003, 'https://fedoraproject.org/', 'fedora.png', ARRAY['fedora0.png','fedora1.png']),
(4, 'Linux Mint', 'Feita para ser simples, estável e familiar a quem vem do Windows. Vem com codecs multimídia prontos para uso e o ambiente Cinnamon, leve e fácil de personalizar.', 'Ubuntu', 2006, 'https://linuxmint.com/', 'mint.png', ARRAY['mint0.png','mint1.png']),
(5, 'Arch Linux', 'Distribuição minimalista de lançamento contínuo (rolling release), em que o usuário monta o sistema do zero. Tem uma documentação (Arch Wiki) referência para todo o mundo Linux.', 'Independente', 2002, 'https://archlinux.org/', 'arch.png', ARRAY['arch0.png','arch1.png']),
(6, 'Manjaro', 'Baseada no Arch, mas com instalador gráfico e configuração pronta para uso. Une a atualização contínua do Arch com um caminho bem mais fácil de instalação.', 'Arch Linux', 2011, 'https://manjaro.org/', 'manjaro.png', ARRAY['manjaro0.png','manjaro1.png']),
(7, 'openSUSE', 'Distribuição de origem alemã, com duas versões principais: Leap, estável, e Tumbleweed, de lançamento contínuo. Destaca-se pela ferramenta de configuração YaST e pelo sistema de arquivos Btrfs com snapshots.', 'Independente', 2005, 'https://www.opensuse.org/', 'opensuse.png', ARRAY['opensuse0.png','opensuse1.png']),
(8, 'Pop!_OS', 'Criada pela System76, com foco em desenvolvedores, criadores e jogadores. Tem bom suporte a placas NVIDIA e recursos de organização de janelas em mosaico.', 'Ubuntu', 2017, 'https://system76.com/pop/', 'popos.png', ARRAY['popos0.png','popos1.png']),
(9, 'elementary OS', 'Distribuição com visual limpo e cuidadoso, inspirado no macOS. Usa o ambiente Pantheon e prioriza simplicidade e consistência no design dos aplicativos.', 'Ubuntu', 2011, 'https://elementary.io/', 'elementary.png', ARRAY['elementary0.png','elementary1.png']),
(10, 'Zorin OS', 'Pensada para facilitar a migração de usuários do Windows e do macOS, com layouts que imitam esses sistemas. Tem visual moderno e funciona bem em computadores mais antigos.', 'Ubuntu', 2009, 'https://zorin.com/os/', 'zorin.png', ARRAY['zorin0.png','zorin1.png']),
(11, 'Kali Linux', 'Distribuição voltada para segurança da informação e testes de invasão (pentest), mantida pela Offensive Security. Já vem com centenas de ferramentas de análise e auditoria.', 'Debian', 2013, 'https://www.kali.org/', 'kali.png', ARRAY['kali0.png','kali1.png']),
(12, 'NixOS', 'Distribuição que usa configuração declarativa: o sistema inteiro é descrito em arquivos e pode ser reproduzido ou revertido com facilidade. Tem uma curva de aprendizado diferente das demais.', 'Independente', 2003, 'https://nixos.org/', 'nixos.png', ARRAY['nixos0.png','nixos1.png']);

/* Como os ids 1..12 foram inseridos manualmente, ajustamos a sequência
   para o próximo INSERT automático começar em 13 (sem colisão de PK) */
SELECT setval('distros_id_seq', 12);
