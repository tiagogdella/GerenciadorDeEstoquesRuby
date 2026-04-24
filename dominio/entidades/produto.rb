class Produto #classe anémica = só tem propriedades
    def initialize(produto_hash)
        self.ID = produto_hash["ID"]
        self.nome = produto_hash["nome"]
        self.descricao = produto_hash["descricao"]
        self.preco = produto_hash["preco"]
        self.quantidade = produto_hash["quantidade"]
    end
    attr_accessor :ID,:nome,:descricao,:preco,:quantidade
end