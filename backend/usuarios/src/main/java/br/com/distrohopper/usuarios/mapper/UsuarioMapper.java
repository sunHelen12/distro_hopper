package br.com.distrohopper.usuarios.mapper;

import br.com.distrohopper.usuarios.dto.UsuarioResponseDTO;
import br.com.distrohopper.usuarios.entity.UsuarioEntity;

// Centraliza as conversões entidade <-> DTO.
// Classe utilitária: métodos estáticos e construtor privado (não se instancia).
public final class UsuarioMapper {

    private UsuarioMapper() {}

    // Entidade -> resposta da API
    public static UsuarioResponseDTO toDto(UsuarioEntity u) {
        return new UsuarioResponseDTO(
            u.getNome(),
            u.getEmail()
        );
    }
}
