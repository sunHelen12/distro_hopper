package br.com.distrohopper.testes.controller;

import br.com.distrohopper.testes.dto.TesteRequestDTO;
import br.com.distrohopper.testes.dto.TesteResponseDTO;
import br.com.distrohopper.testes.service.TesteService;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@RestController
@RequestMapping("/testes")
@CrossOrigin // libera chamadas do app Flutter
public class TesteController {

    private final TesteService service;

    public TesteController(TesteService service) {
        this.service = service;
    }

    // GET /testes?email=linus.pinguim@distrohopper.com
    @GetMapping
    public List<TesteResponseDTO> listar(@RequestParam String email) {
        return service.listarPorUsuario(email);
    }

    // POST /testes com o JSON do TesteRequestDTO no corpo.
    // @Valid ativa o Bean Validation: JSON inválido -> 400 automático.
    // Devolve 201 + o teste criado (id gerado pelo banco; data definida no TesteMapper)
    @PostMapping
    public ResponseEntity<TesteResponseDTO> criar(
            @Valid @RequestBody TesteRequestDTO dto) {
        TesteResponseDTO criado = service.criar(dto);
        return ResponseEntity.status(HttpStatus.CREATED).body(criado);
    }

    // DELETE /testes/5?email=linus.pinguim@distrohopper.com
    // 204 se removeu; 404 se não existe ou não é do usuário
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> remover(@PathVariable Integer id,
                                        @RequestParam String email) {
        return service.remover(id, email)
            ? ResponseEntity.noContent().build()   // 204
            : ResponseEntity.notFound().build();   // 404
    }
}
