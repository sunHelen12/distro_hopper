package br.com.distrohopper.distros.service;

import br.com.distrohopper.distros.dto.DistroResponseDTO;
import br.com.distrohopper.distros.dto.PaginaDistrosDTO;
import br.com.distrohopper.distros.mapper.DistroMapper;
import br.com.distrohopper.distros.repository.DistroRepository;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.Optional;

@Service
@Transactional(readOnly = true) // este serviço só faz leituras
public class DistroService {

    private static final int LIMITE_MAXIMO = 50;

    private final DistroRepository repo;

    public DistroService(DistroRepository repo) {
        this.repo = repo;
    }

    // Devolve uma PÁGINA já convertida para DTO (base do lazy-loading no app)
    public PaginaDistrosDTO listar(int pagina, int limite, String busca) {
        // Valores fora da faixa seriam rejeitados pelo PageRequest (erro 500):
        // página mínima 1; limite entre 1 e LIMITE_MAXIMO
        int paginaValida = Math.max(pagina, 1);
        int limiteValido = Math.min(Math.max(limite, 1), LIMITE_MAXIMO);

        Pageable paginacao = PageRequest.of(paginaValida - 1, limiteValido, Sort.by("id"));
        Page<DistroResponseDTO> page = repo.findByNomeContainingIgnoreCase(busca, paginacao)
            .map(DistroMapper::toDto);

        return new PaginaDistrosDTO(
            page.getContent(),
            page.getTotalElements(),
            page.hasNext()
        );
    }

    public Optional<DistroResponseDTO> buscarPorId(Integer id) {
        return repo.findById(id).map(DistroMapper::toDto);
    }
}
