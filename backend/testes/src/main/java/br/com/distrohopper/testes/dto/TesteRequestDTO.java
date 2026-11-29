package br.com.distrohopper.testes.dto;

import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;

// Corpo do POST (id e data gerados pelo banco).
// Record já dá construtor, acesso aos campos e desserialização
// automática pelo Jackson. O @Valid no controller barra requisições
// inválidas com 400 antes de chegar ao service.
public record TesteRequestDTO(

    @NotNull(message = "Informe a distro testada")
    Integer idDistro,

    @NotBlank(message = "Informe o e-mail do usuário")
    String usuario,

    // Pode ser null (o mapper aplica o default 0), mas se vier tem que ser 0..5
    @Min(value = 0, message = "A nota mínima é 0")
    @Max(value = 5, message = "A nota máxima é 5")
    Integer nota,

    String comentario,
    String ambiente,
    String versao
) {}
