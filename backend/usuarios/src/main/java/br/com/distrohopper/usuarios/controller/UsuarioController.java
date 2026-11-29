package br.com.distrohopper.usuarios.controller;

import br.com.distrohopper.usuarios.dto.LoginRequestDTO;
import br.com.distrohopper.usuarios.dto.UsuarioResponseDTO;
import br.com.distrohopper.usuarios.service.UsuarioService;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@RestController
@CrossOrigin // libera chamadas do app Flutter
public class UsuarioController {

    private final UsuarioService service;

    public UsuarioController(UsuarioService service) {
        this.service = service;
    }

    // GET /usuarios -> lista todas as contas
    @GetMapping("/usuarios")
    public List<UsuarioResponseDTO> listar() {
        return service.listar();
    }

    // POST /login com { "email": "..." } no corpo
    // 200 com o usuário se a conta existir; 401 se não existir;
    // 400 automático se o e-mail for inválido (Bean Validation)
    @PostMapping("/login")
    public ResponseEntity<UsuarioResponseDTO> login(
            @Valid @RequestBody LoginRequestDTO dto) {
        return service.login(dto.email())
            .map(ResponseEntity::ok)
            .orElse(ResponseEntity.status(HttpStatus.UNAUTHORIZED).build());
    }
}
