package br.com.distrohopper.distros.mapper;

import br.com.distrohopper.distros.dto.DistroResponseDTO;
import br.com.distrohopper.distros.entity.DistroEntity;

// Centraliza as conversões entidade <-> DTO.
// Classe utilitária: métodos estáticos e construtor privado (não se instancia).
public final class DistroMapper {

    private DistroMapper() {}

    // Entidade -> resposta da API
    public static DistroResponseDTO toDto(DistroEntity d) {
        return new DistroResponseDTO(
            d.getId(),
            d.getNome(),
            d.getDescricao(),
            d.getBase(),
            d.getAno(),
            d.getSite(),
            d.getLogo(),
            d.getImagens()
        );
    }
}
