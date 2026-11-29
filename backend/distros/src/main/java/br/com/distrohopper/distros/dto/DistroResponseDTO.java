package br.com.distrohopper.distros.dto;

// Chaves que o front chama --> id, nome, descricao, base, ano, site, logo, imagens
// (mesmas do antigo distros.json: o Distro.fromJson do Flutter não muda)
public record DistroResponseDTO(
    Integer id,
    String nome,
    String descricao,
    String base,
    Integer ano,
    String site,
    String logo,
    String[] imagens // vira array de strings no JSON
) {}
