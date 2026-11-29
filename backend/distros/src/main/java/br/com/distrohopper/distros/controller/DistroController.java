package br.com.distrohopper.distros.controller;

import br.com.distrohopper.distros.dto.DistroResponseDTO;
import br.com.distrohopper.distros.service.DistroService;
import org.springframework.data.domain.Page;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.util.Map;

@RestController
@RequestMapping("/distros")
@CrossOrigin // libera chamadas do app Flutter
public class DistroController {

    private final DistroService service;

    public DistroController(DistroService service) {
        this.service = service;
    }

    // GET /distros?pagina=1&limite=4&busca=ubu
    @GetMapping
    public Map<String, Object> listar(
            @RequestParam(defaultValue = "1") int pagina,
            @RequestParam(defaultValue = "4") int limite,
            @RequestParam(defaultValue = "") String busca) {

        Page<DistroResponseDTO> page = service.listar(pagina, limite, busca);

        // Contrato que o app espera: { distros, total, temMais }
        return Map.of(
            "distros", page.getContent(),
            "total", page.getTotalElements(),
            "temMais", page.hasNext() // o app usa isso para o lazy-loading
        );
    }

    // GET /distros/4 -> 200 com a distro ou 404
    @GetMapping("/{id}")
    public ResponseEntity<DistroResponseDTO> buscar(@PathVariable Integer id) {
        return service.buscarPorId(id)
            .map(ResponseEntity::ok)
            .orElse(ResponseEntity.notFound().build());
    }
}
