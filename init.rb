require_relative "Display/menu"
require_relative "Display/operacoes_de_tela"
require_relative "core/cadastro_produto"
require_relative "core/listar_produtos"
require_relative "core/retirar_estoque"

produtos = [
    {
    ID: Time.now.to_i,
    nome: "Camiseta",
    descricao: "Camiseta de algodão, disponível em várias cores e tamanhos.",
    preco: 29.99,
    quantidade: 100
    }
]
iniciar_menu(produtos)