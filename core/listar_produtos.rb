require 'terminal-table'

def listar_produtos(produtos)
    mensagem_amarelo("========Lista de Produtos==========", false, false)

    table = Terminal::Table.new do |t|
        t.headings = ['ID', 'Nome', 'Descrição', 'Preço', 'Quantidade']
        produtos.each do |produto|
            t.add_row([produto[:ID], produto[:nome], produto[:descricao], produto[:preco], produto[:quantidade]])
        end
    end
    puts table
    
    mensagem_amarelo("Digite 'Enter' para continuar...", false, false)
    gets
end