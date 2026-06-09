class ProdutosController < ApplicationController
  # Isso é o equivalente exato ao @UseGuards(JwtAuthGuard)
  before_action :authorize_request!

  def index
    # Faz o SELECT no Oracle limitando a 10 registros
    # O pluck ou select evita o tráfego de dados inúteis na rede
    produtos = Pcprodut.select(:codprod, :descricao, :embalagem, :qtunit, :codepto)
                       .limit(10)

    # Converte os dados do banco magicamente para JSON e retorna (Status 200)
    render json: produtos
  end
end