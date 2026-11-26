@param String titulo
@param String paginaAtiva
@param gg.jte.Content conteudo

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${titulo} - Minha Watchlist</title>
    <link rel="stylesheet" href="/css/estilo.css">
</head>
<body>
    <header class="topbar">
        <div class="topbar-container">
            <a href="/" class="brand">
                <span class="brand-icon">🎬</span>
                <span>Minha Watchlist</span>
            </a>

            <nav class="nav-links">
                <a href="/" class="nav-item ${"inicio".equals(paginaAtiva) ? "ativo" : ""}">Início</a>
                <a href="/filmes" class="nav-item ${"lista".equals(paginaAtiva) ? "ativo" : ""}">Minha Lista</a>
                <a href="/filmes/novo" class="nav-item ${"novo".equals(paginaAtiva) ? "ativo" : ""}">Adicionar Título</a>
                <a href="/assistidos" class="nav-item ${"assistidos".equals(paginaAtiva) ? "ativo" : ""}">Já Assisti</a>
            </nav>
        </div>
    </header>

    <main class="container">
        ${conteudo}
    </main>
</body>
</html>
