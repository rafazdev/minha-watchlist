@import java.util.List
@import br.com.watchlist.model.Filme
@param List<Filme> filmes

@template.layout(
    titulo = "Minha Lista",
    paginaAtiva = "lista",
    conteudo = @`
        <div class="page-header flex-between">
            <div>
                <h1>Para assistir (${filmes.size()})</h1>
                <p>Títulos salvos na sua watchlist.</p>
            </div>
            <a href="/filmes/novo" class="btn btn-primario">+ Adicionar</a>
        </div>

        @if(filmes.isEmpty())
            <div class="card empty-state">
                <p>Nenhum título ainda. Que tal adicionar um?</p>
                <a href="/filmes/novo" class="btn btn-primario">Adicionar primeiro título</a>
            </div>
        @else
            <div class="card table-container">
                <table>
                    <thead>
                        <tr>
                            <th>Nome</th>
                            <th>Tipo</th>
                            <th>Gênero</th>
                            <th>Plataforma</th>
                            <th>Data prevista</th>
                            <th>Ação</th>
                        </tr>
                    </thead>
                    <tbody>
                        @for(var f : filmes)
                            <tr>
                                <td><strong>${f.getNome()}</strong></td>
                                <td><span class="badge badge-tipo">${f.getTipo()}</span></td>
                                <td>${f.getGenero()}</td>
                                <td><span class="badge badge-plat">${f.getPlataforma()}</span></td>
                                <td>${f.getDataPrevistaFormatada()}</td>
                                <td>
                                    <form method="post" action="/filmes/${f.getId()}/assistir">
                                        <button type="submit" class="btn btn-assistir">Assisti!</button>
                                    </form>
                                </td>
                            </tr>
                        @endfor
                    </tbody>
                </table>
            </div>
        @endif
    `
)
