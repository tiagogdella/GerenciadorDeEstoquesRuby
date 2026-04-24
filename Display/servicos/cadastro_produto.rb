def cadastro_produto
    mensagem("Iniciando cadastro de produto...", true, true, 0.5)
    mensagem("Digite o nome do produto:", false, false )
    nome = gets.to_s.chomp
    limpar_tela()

    mensagem("Digite a descrição do produto (#{nome}): ", false, false)
    descricao = gets.to_s.chomp
    limpar_tela()

    mensagem("Digite o preço do produto (#{nome}): ", false, false)
    preco = gets.to_f
    limpar_tela()

    mensagem("Digite a quantidade de estoque do produto (#{nome}): ", false, false)
    quantidade_estoque = gets.to_i
    limpar_tela()

    id = Time.now.to_i # Gerar um ID único com base no timestamp

    p = Produto.new({
        "ID" => id,
        "nome"=> nome,
        "descricao"=> descricao,
        "preco"=>preco,
        "quantidade"=> quantidade_estoque
    })
    
    ProdutoServico.adicionar(p)

    mensagem_verde("Produto '#{nome}' cadastrado com sucesso!", true, true, 3)
    
end