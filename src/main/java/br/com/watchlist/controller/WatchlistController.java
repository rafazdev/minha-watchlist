package br.com.watchlist.controller;

import br.com.watchlist.model.Filme;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import java.util.concurrent.atomic.AtomicLong;

@Controller
public class WatchlistController {

    private final List<Filme> filmes = new ArrayList<>();
    private final List<Filme> assistidos = new ArrayList<>();
    private final AtomicLong contadorId = new AtomicLong(1);

    public WatchlistController() {
        // Dados iniciais iguais aos do wireframe para facilitar os testes
        filmes.add(new Filme(contadorId.getAndIncrement(), "Stranger Things", "Série", "Ficção", "Netflix", LocalDate.of(2026, 11, 12)));
        filmes.add(new Filme(contadorId.getAndIncrement(), "Divertida Mente 2", "Filme", "Animação", "Disney+", LocalDate.of(2026, 11, 15)));
        filmes.add(new Filme(contadorId.getAndIncrement(), "Wandinha", "Série", "Comédia", "Netflix", LocalDate.of(2026, 11, 20)));
        filmes.add(new Filme(contadorId.getAndIncrement(), "Homem-Aranha: Através do Aranhaverso", "Filme", "Ação", "Max", LocalDate.of(2026, 11, 28)));

        Filme a1 = new Filme(contadorId.getAndIncrement(), "Round 6", "Série", "Ficção", "Netflix", null);
        a1.setDataAssistido(LocalDate.of(2026, 10, 2));
        a1.setNota(5);

        Filme a2 = new Filme(contadorId.getAndIncrement(), "Barbie", "Filme", "Comédia", "Max", null);
        a2.setDataAssistido(LocalDate.of(2026, 10, 18));
        a2.setNota(4);

        Filme a3 = new Filme(contadorId.getAndIncrement(), "One Piece", "Série", "Animação", "Netflix", null);
        a3.setDataAssistido(LocalDate.of(2026, 10, 25));
        a3.setNota(5);

        assistidos.add(a1);
        assistidos.add(a2);
        assistidos.add(a3);
    }

    // Tela 1: Página Inicial
    @GetMapping("/")
    public String inicio(Model model) {
        model.addAttribute("total", filmes.size());
        model.addAttribute("totalAssistidos", assistidos.size());
        return "index";
    }

    // Tela 3: Minha Lista (títulos para assistir)
    @GetMapping("/filmes")
    public String listarFilmes(Model model) {
        model.addAttribute("filmes", filmes);
        return "lista";
    }

    // Tela 2: Formulário de Adicionar Título
    @GetMapping("/filmes/novo")
    public String novoFilmeForm() {
        return "formulario";
    }

    // Salva o novo título na lista em memória e redireciona para /filmes
    @PostMapping("/filmes")
    public String salvarFilme(Filme filme) {
        filme.setId(contadorId.getAndIncrement());
        if (filme.getTipo() == null || filme.getTipo().isBlank()) {
            filme.setTipo("Filme");
        }
        filmes.add(filme);
        return "redirect:/filmes";
    }

    // Bônus: Move um título da lista de "Para assistir" para "Já assisti"
    @PostMapping("/filmes/{id}/assistir")
    public String marcarComoAssistido(@PathVariable Long id) {
        Optional<Filme> encontrado = filmes.stream()
                .filter(f -> f.getId().equals(id))
                .findFirst();

        if (encontrado.isPresent()) {
            Filme titulo = encontrado.get();
            filmes.remove(titulo);
            titulo.setDataAssistido(LocalDate.now());
            if (titulo.getNota() == null) {
                titulo.setNota(5);
            }
            assistidos.add(0, titulo);
        }

        return "redirect:/filmes";
    }

    // Tela 4: Já Assisti
    @GetMapping("/assistidos")
    public String listarAssistidos(Model model) {
        model.addAttribute("assistidos", assistidos);
        return "assistidos";
    }

    // Bônus: Atualiza a nota (1 a 5) de um título assistido
    @PostMapping("/assistidos/{id}/avaliar")
    public String avaliarTitulo(@PathVariable Long id, @RequestParam("nota") int nota) {
        assistidos.stream()
                .filter(a -> a.getId().equals(id))
                .findFirst()
                .ifPresent(a -> a.setNota(Math.max(1, Math.min(5, nota))));

        return "redirect:/assistidos";
    }
}
