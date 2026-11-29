package br.com.distrohopper.distros.repository;

import br.com.distrohopper.distros.entity.DistroEntity;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;

public interface DistroRepository extends JpaRepository<DistroEntity, Integer> {

    // O Spring gera o SQL: WHERE nome ILIKE '%busca%' com LIMIT/OFFSET automáticos
    Page<DistroEntity> findByNomeContainingIgnoreCase(String nome, Pageable pageable);
}
