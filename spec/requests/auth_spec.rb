require 'swagger_helper'

RSpec.describe 'Autenticação API', type: :request do
  path '/login' do
    post 'Realiza login via WinThor' do
      tags 'Autenticação'
      consumes 'application/json'
      produces 'application/json'

      # Define o payload que o Swagger vai pedir na caixinha de input
      parameter name: :credenciais, in: :body, schema: {
        type: :object,
        properties: {
          cpf: { type: :string, example: '12345678900' },
          password: { type: :string, example: 'SENHATESTE' }
        },
        required: [ 'cpf', 'password' ]
      }

      response '200', 'Login realizado com sucesso' do
        schema type: :object,
               properties: {
                 access_token: { type: :string, example: 'eyJhbGciOiJIUzI1NiJ9...' },
                 user: {
                   type: :object,
                   properties: {
                     cpf: { type: :string, example: '12345678900' },
                     name: { type: :string, example: 'JOAO SILVA' },
                     registration: { type: :integer, example: 1234 },
                     branch: { type: :integer, example: 1 },
                     role: { type: :string, example: '10_VENDAS' }
                   }
                 }
               }
        run_test!
      end

      response '401', 'Credenciais inválidas ou usuário inativo' do
        schema type: :object,
               properties: {
                 error: { type: :string, example: 'Credenciais inválidas ou usuário inativo.' }
               }
        run_test!
      end
    end
  end
end