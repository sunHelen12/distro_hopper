package br.com.distrohopper.testes.mapper;

import br.com.distrohopper.testes.dto.TesteRequestDTO;
import br.com.distrohopper.testes.dto.TesteResponseDTO;
import br.com.distrohopper.testes.entity.TesteEntity;
import java.time.OffsetDateTime;

// Centraliza as conversões entidade <-> DTO.
// Classe utilitária: métodos estáticos e construtor privado (não se instancia).
public final class TesteMapper {

    private TesteMapper() {}

    // Entidade -> resposta da API
    public static TesteResponseDTO toDto(TesteEntity t) {
        return new TesteResponseDTO(
            t.getId(),
            t.getIdDistro(),
            t.getEmailUsuario(),
            t.getNota(),
            t.getComentario(),
            t.getAmbiente(),
            t.getVersao(),
            t.getData()
        );
    }

    // Request (POST) -> entidade pronta para salvar
    public static TesteEntity toEntity(TesteRequestDTO dto) {
        TesteEntity t = new TesteEntity();
        t.setIdDistro(dto.idDistro());
        t.setEmailUsuario(dto.usuario());
        // Campos ausentes no JSON chegam null: aplicamos os defaults
        t.setNota(dto.nota() == null ? 0 : dto.nota());
        t.setComentario(dto.comentario() == null ? "" : dto.comentario());
        t.setAmbiente(dto.ambiente() == null ? "" : dto.ambiente());
        t.setVersao(dto.versao() == null ? "" : dto.versao());
        t.setData(OffsetDateTime.now());
        return t;
    }
}
