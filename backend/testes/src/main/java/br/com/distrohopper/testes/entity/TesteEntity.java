package br.com.distrohopper.testes.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import java.time.OffsetDateTime;

@Entity
@Table(name = "testes")
@Getter
@Setter
@NoArgsConstructor // construtor público sem argumentos (JPA + mapper usam)
public class TesteEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY) // id gerado pelo SERIAL do Postgres
    private Integer id;

    @Column(name = "id_distro", nullable = false)
    private Integer idDistro;

    @Column(name = "email_usuario", nullable = false)
    private String emailUsuario;

    private Integer nota;
    private String comentario;
    private String ambiente;
    private String versao;

    // Hibernate grava OffsetDateTime como TIMESTAMPTZ automaticamente
    private OffsetDateTime data;
}
