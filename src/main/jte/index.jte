@param int total
@param int totalAssistidos

@template.layout(
    titulo = "Página Inicial",
    paginaAtiva = "inicio",
    conteudo = @`
        <section class="hero-card">
            <div class="hero-banner" aria-hidden="true">🍿🎥✨</div>
            <div class="hero-texto">
                <h1>Bem-vindo(a) à sua Watchlist!</h1>
                <p>Você tem <strong>${total}</strong> ${total == 1 ? "título" : "títulos"} para assistir e <strong>${totalAssistidos}</strong> ${totalAssistidos == 1 ? "marcado" : "marcados"} como já assistidos.</p>
                <div class="hero-acoes">
                    <a href="/filmes" class="btn btn-primario">Minha Lista (${total})</a>
                    <a href="/filmes/novo" class="btn btn-secundario">+ Adicionar Título</a>
                    <a href="/assistidos" class="btn btn-neutro">Já Assisti (${totalAssistidos})</a>
                </div>
            </div>
        </section>
    `
)
