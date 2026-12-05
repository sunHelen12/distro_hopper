package br.com.distrohopper.usuarios.service;

import br.com.distrohopper.usuarios.dto.UsuarioResponseDTO;
import br.com.distrohopper.usuarios.mapper.UsuarioMapper;
import br.com.distrohopper.usuarios.repository.UsuarioRepository;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;
import java.util.Optional;

@Service
@Transactional(readOnly = true) // este serviço só faz leituras
public class UsuarioService {

    private final UsuarioRepository repo;

    public UsuarioService(UsuarioRepository repo) {
        this.repo = repo;
    }

    // Contas que alimentam o diálogo "Escolha uma conta" do app
    public List<UsuarioResponseDTO> listar() {
        return repo.findAll(Sort.by("nome"))
            .stream()
            .map(UsuarioMapper::toDto)
            .toList();
    }

    // Regra de negócio do login: a conta existe se o e-mail estiver cadastrado
    public Optional<UsuarioResponseDTO> login(String email) {
        return repo.findById(email).map(UsuarioMapper::toDto);
    }
}
