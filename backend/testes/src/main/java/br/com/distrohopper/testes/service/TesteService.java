package br.com.distrohopper.testes.service;

import br.com.distrohopper.testes.dto.TesteRequestDTO;
import br.com.distrohopper.testes.dto.TesteResponseDTO;
import br.com.distrohopper.testes.entity.TesteEntity;
import br.com.distrohopper.testes.mapper.TesteMapper;
import br.com.distrohopper.testes.repository.TesteRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;

@Service
public class TesteService {

    private final TesteRepository testeRepository;

    public TesteService(TesteRepository testeRepository) {
        this.testeRepository = testeRepository;
    }

    @Transactional(readOnly = true) // só leitura: o Hibernate dispensa a checagem de alterações
    public List<TesteResponseDTO> listarPorUsuario(String email) {
        return testeRepository.findByEmailUsuarioOrderByDataDesc(email)
            .stream()
            .map(TesteMapper::toDto)
            .toList();
    }

    public TesteResponseDTO criar(TesteRequestDTO dto) {
        TesteEntity salvo = testeRepository.save(TesteMapper.toEntity(dto));
        return TesteMapper.toDto(salvo);
    }

    // Método derivado de DELETE precisa de transação
    @Transactional
    public boolean remover(Integer id, String email) {
        return testeRepository.deleteByIdAndEmailUsuario(id, email) > 0;
    }
}
