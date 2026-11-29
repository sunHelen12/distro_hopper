package br.com.distrohopper.usuarios.entity;

import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Entity
@Table(name = "usuarios")
@Getter
@NoArgsConstructor // exigido pelo JPA; serviço de leitura não precisa de setters
public class UsuarioEntity {

    // O e-mail é a chave primária (não existe id numérico nesta tabela)
    @Id
    private String email;

    private String nome;
}
