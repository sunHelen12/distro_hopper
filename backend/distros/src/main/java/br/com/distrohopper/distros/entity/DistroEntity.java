package br.com.distrohopper.distros.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Entity
@Table(name = "distros")
@Getter
@NoArgsConstructor // exigido pelo JPA; serviço de leitura não precisa de setters
public class DistroEntity {

    @Id
    private Integer id;

    private String nome;

    @Column(columnDefinition = "TEXT")
    private String descricao;

    private String base;
    private Integer ano;
    private String site;
    private String logo;

    // Hibernate 6 mapeia String[] para a coluna text[] do Postgres
    @Column(columnDefinition = "text[]")
    private String[] imagens;
}
