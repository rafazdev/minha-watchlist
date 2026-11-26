@import java.util.List
@import br.com.watchlist.model.Filme
@param List<Filme> assistidos

@template.layout(
    titulo = "Já Assisti",
    paginaAtiva = "assistidos",
    conteudo = @`
        <div class="page-header">
            <h1>Já assisti (${assistidos.size()})</h1>
            <p>Filmes e séries que você já conferiu e avaliou.</p>
        </div>

        @if(assistidos.isEmpty())
            <div class="card empty-state">
                <p>Você ainda não marcou nenhum título como assistido.</p>
                <a href="/filmes" class="btn btn-primario">Ver minha lista</a>
            </div>
        @else
            <div class="card table-container">
                <table>
                    <thead>
                        <tr>
                            <th>Nome</th>
                            <th>Tipo</th>
                            <th>Nota</th>
                            <th>Assistido</th>
                        </tr>
                    </thead>
                    <tbody>
                        @for(var a : assistidos)
                            <tr>
                                <td><strong>${a.getNome()}</strong></td>
                                <td><span class="badge badge-tipo">${a.getTipo()}</span></td>
                                <td>
                                    <form method="post" action="/assistidos/${a.getId()}/avaliar" class="nota-form">
                                        <span class="estrelas" title="Nota: ${a.getNota() != null ? a.getNota() : 5} de 5">
                                            @for(int i = 1; i <= 5; i++)
                                                @if(a.getNota() != null && i <= a.getNota()) ★ @else ☆ @endif
                                            @endfor
                                        </span>
                                        <input type="number" name="nota" min="1" max="5" value="${a.getNota() != null ? a.getNota() : 5}" class="input-nota" aria-label="Nota de 1 a 5">
                                        <button type="submit" class="btn btn-mini">OK</button>
                                    </form>
                                </td>
                                <td>${a.getDataAssistidoFormatada()}</td>
                            </tr>
                        @endfor
                    </tbody>
                </table>
            </div>
        @endif
    `
)
