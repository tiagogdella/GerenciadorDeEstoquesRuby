def iniciar_menu(produtos = [])
    loop do 
        mensagem_amarelo("========Escolha uma opção:==========", false, false)
        mensagem_azul("1- Cadastro de produtos", false, false)
        mensagem_azul("2- Lista de produtos", false, false)
        mensagem_azul("3- Retirada do estoque", false, false)
        mensagem_azul("4- Sair", false, false)

        opcao = gets.chomp.to_i

        case opcao
        when 1
            cadastro_produto(produtos)
        when 2
            listar_produtos(produtos)
        when 3
            retirar_estoque(produtos)
        when 4
            puts "Saindo do programa..."
            break
        else
            puts "Opção inválida. Tente novamente."
        end
     end
end