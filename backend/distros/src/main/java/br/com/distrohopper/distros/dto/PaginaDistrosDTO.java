package br.com.distrohopper.distros.dto;

import java.util.List;

// Resposta do GET /distros. Chaves que o front chama --> distros, total, temMais
// (o app usa "temMais" para decidir se pede a próxima página no lazy-loading)
public record PaginaDistrosDTO(
    List<DistroResponseDTO> distros,
    long total,
    boolean temMais
) {}
