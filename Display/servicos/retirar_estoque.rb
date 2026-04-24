def retirar_estoque
    limpar_tela()
    mensagem_amarelo("========Retirada de Estoque==========", false, false)
    mensagem("Escolha um produto para retirar do estoque:", false, false)

        produtos = ProdutoServico.todos

        table = Terminal::Table.new do |t|
            t.headings = ['ID', 'Nome', 'Quantidade']
            produtos.each do |produto|
                t.add_row [produto.ID, produto.nome, produto.quantidade]
            end
        end
        puts table

        mensagem_amarelo("Digite o ID do produto para retirar do estoque:", false, false)
        id_produto = gets.chomp.to_i

        produto = produtos.find{|p| p.ID== id_produto}
        if(!produto)
            mensagem_vermelho("Produto com ID #{id_produto} não encontrado./n
            Deseja digitar o num. novamente? (s/n)",
             true, true, 3)
             opcao = gets.chomp.downcase
             if opcao == 's' || opcao == "sim"
                retirar_estoque()
             else                 return
             end
        end

        limpar_tela()
        mensagem_azul("Digite a quantidade que deseja retirar do estoque do produto '#{produto.nome}':", false, false)
        quantidade_retirada = gets.chomp.to_i
        produto.quantidade -= quantidade_retirada
        produtos.delete(produto) if produto.quantidade <= 0

        ProdutoServico.atualizar(produto)

        mensagem_verde("Retirada de estoque realizada com sucesso!", true, true, 3)
        listar_produtos()



end
