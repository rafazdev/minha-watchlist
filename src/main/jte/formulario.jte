@template.layout(
    titulo = "Adicionar Título",
    paginaAtiva = "novo",
    conteudo = @`
        <div class="page-header">
            <h1>Novo título</h1>
            <p>Cadastre um filme ou série para entrar na sua lista.</p>
        </div>

        <form method="post" action="/filmes" class="card form-card">
            <div class="form-group">
                <label for="nome">Nome</label>
                <input type="text" id="nome" name="nome" placeholder="Ex: Stranger Things" required>
            </div>

            <div class="form-group">
                <label>Tipo</label>
                <div class="radio-group">
                    <label class="radio-label">
                        <input type="radio" name="tipo" value="Filme" checked> Filme
                    </label>
                    <label class="radio-label">
                        <input type="radio" name="tipo" value="Série"> Série
                    </label>
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label for="genero">Gênero</label>
                    <select id="genero" name="genero" required>
                        <option value="Ação">Ação</option>
                        <option value="Comédia">Comédia</option>
                        <option value="Terror">Terror</option>
                        <option value="Animação">Animação</option>
                        <option value="Ficção">Ficção</option>
                    </select>
                </div>

                <div class="form-group">
                    <label for="plataforma">Plataforma</label>
                    <select id="plataforma" name="plataforma" required>
                        <option value="Netflix">Netflix</option>
                        <option value="Disney+">Disney+</option>
                        <option value="Max">Max</option>
                        <option value="Prime">Prime</option>
                        <option value="Outro">Outro</option>
                    </select>
                </div>
            </div>

            <div class="form-group">
                <label for="dataPrevista">Quando vou assistir</label>
                <input type="date" id="dataPrevista" name="dataPrevista" required>
            </div>

            <div class="form-actions">
                <button type="submit" class="btn btn-primario">Salvar</button>
                <a href="/filmes" class="btn btn-cancelar">Cancelar</a>
            </div>
        </form>
    `
)
