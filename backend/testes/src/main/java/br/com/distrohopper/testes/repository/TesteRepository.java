package br.com.distrohopper.testes.repository;

import br.com.distrohopper.testes.entity.TesteEntity;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface TesteRepository extends JpaRepository<TesteEntity, Integer> {

    // SELECT ... WHERE email_usuario = ? ORDER BY data DESC
    List<TesteEntity> findByEmailUsuarioOrderByDataDesc(String emailUsuario);

    // DELETE ... WHERE id = ? AND email_usuario = ? (retorna quantas linhas apagou)
    long deleteByIdAndEmailUsuario(Integer id, String emailUsuario);
}
