require 'swagger_helper'

RSpec.describe 'Produtos API', type: :request do
  path '/produtos' do
    get 'Lista os produtos do WinThor' do
      tags 'Produtos'
      produces 'application/json'
      security [bearerAuth: []] # <--- Adicione esta linha

      response '200', 'Produtos encontrados com sucesso' do
        schema type: :array,
               items: {
                 type: :object,
                 properties: {
                   codprod: { type: :integer, example: 2 },
                   descricao: { type: :string, example: '15790 PRODUTOS DE NATAL DIVERSOS' },
                   embalagem: { type: :string, example: 'UN' },
                   qtunit: { type: :number, example: 1.0 },
                   codepto: { type: :integer, example: 200 }
                 }
               }

        run_test!
      end
    end
  end
end