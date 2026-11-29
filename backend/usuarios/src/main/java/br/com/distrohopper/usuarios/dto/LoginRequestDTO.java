package br.com.distrohopper.usuarios.dto;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;

// Corpo do POST /login: { "email": "..." }
// O @Valid no controller faz a requisição nem chegar ao service se for inválida
public record LoginRequestDTO(
    @NotBlank(message = "O e-mail é obrigatório")
    @Email(message = "Informe um e-mail válido")
    String email
) {}
