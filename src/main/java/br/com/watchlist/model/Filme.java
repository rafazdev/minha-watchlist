package br.com.watchlist.model;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;

public class Filme {

    private Long id;
    private String nome;
    private String tipo;
    private String genero;
    private String plataforma;
    private LocalDate dataPrevista;

    // Campos extras para a tela de títulos já assistidos
    private LocalDate dataAssistido;
    private Integer nota;

    public Filme() {
    }

    public Filme(Long id, String nome, String tipo, String genero, String plataforma, LocalDate dataPrevista) {
        this.id = id;
        this.nome = nome;
        this.tipo = tipo;
        this.genero = genero;
        this.plataforma = plataforma;
        this.dataPrevista = dataPrevista;
    }

    public String getDataPrevistaFormatada() {
        if (this.dataPrevista == null) {
            return "-";
        }
        return this.dataPrevista.format(DateTimeFormatter.ofPattern("dd/MM/yyyy"));
    }

    public String getDataAssistidoFormatada() {
        if (this.dataAssistido == null) {
            return "-";
        }
        return this.dataAssistido.format(DateTimeFormatter.ofPattern("dd/MM/yyyy"));
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getNome() {
        return nome;
    }

    public void setNome(String nome) {
        this.nome = nome;
    }

    public String getTipo() {
        return tipo;
    }

    public void setTipo(String tipo) {
        this.tipo = tipo;
    }

    public String getGenero() {
        return genero;
    }

    public void setGenero(String genero) {
        this.genero = genero;
    }

    public String getPlataforma() {
        return plataforma;
    }

    public void setPlataforma(String plataforma) {
        this.plataforma = plataforma;
    }

    public LocalDate getDataPrevista() {
        return dataPrevista;
    }

    public void setDataPrevista(LocalDate dataPrevista) {
        this.dataPrevista = dataPrevista;
    }

    public LocalDate getDataAssistido() {
        return dataAssistido;
    }

    public void setDataAssistido(LocalDate dataAssistido) {
        this.dataAssistido = dataAssistido;
    }

    public Integer getNota() {
        return nota;
    }

    public void setNota(Integer nota) {
        this.nota = nota;
    }
}
