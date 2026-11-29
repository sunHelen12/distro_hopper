package br.com.distrohopper.testes.dto;

import java.time.OffsetDateTime;

// chaves que o front chama -->  id, idDistro, usuario, nota, comentario, ambiente, versao, data
public record TesteResponseDTO(
    Integer id, 
    Integer idDistro,
    String usuario,
    Integer nota, 
    String comentario,
    String ambiente,
    String versao,
    OffsetDateTime data
) {
} 