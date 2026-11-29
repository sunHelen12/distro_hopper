package br.com.distrohopper.distros.service;

import br.com.distrohopper.distros.dto.DistroResponseDTO;
import br.com.distrohopper.distros.mapper.DistroMapper;
import br.com.distrohopper.distros.repository.DistroRepository;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import java.util.Optional;

@Service
public class DistroService {

    private final DistroRepository repo;

    public DistroService(DistroRepository repo) {
        this.repo = repo;
    }

    // Devolve uma PÁGINA já convertida para DTO (base do lazy-loading no app)
    public Page<DistroResponseDTO> listar(int pagina, int limite, String busca) {
        Pageable paginacao = PageRequest.of(pagina - 1, limite, Sort.by("id"));
        return repo.findByNomeContainingIgnoreCase(busca, paginacao)
            .map(DistroMapper::toDto);
    }

    public Optional<DistroResponseDTO> buscarPorId(Integer id) {
        return repo.findById(id).map(DistroMapper::toDto);
    }
}
