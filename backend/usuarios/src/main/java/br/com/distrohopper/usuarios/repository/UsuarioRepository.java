package br.com.distrohopper.usuarios.repository;

import br.com.distrohopper.usuarios.entity.UsuarioEntity;
import org.springframework.data.jpa.repository.JpaRepository;

// A PK é o e-mail (String), por isso JpaRepository<UsuarioEntity, String>.
// O findById(email) herdado já resolve o login; não precisa de métodos extras.
public interface UsuarioRepository extends JpaRepository<UsuarioEntity, String> {
}
