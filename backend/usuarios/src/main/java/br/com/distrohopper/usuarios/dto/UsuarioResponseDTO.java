package br.com.distrohopper.usuarios.dto;

// Chaves que o front chama --> nome, email
// (o Autenticador do Flutter monta Usuario(item['nome'], item['email']))
public record UsuarioResponseDTO(
    String nome,
    String email
) {}
