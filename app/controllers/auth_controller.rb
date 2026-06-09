# app/controllers/auth_controller.rb
class AuthController < ApplicationController
  # Ignora a verificação de token CSRF para requisições de API (padrão em APIs JSON)
  skip_before_action :verify_authenticity_token, raise: false

  def login
    # Extrai o DTO (Params no Rails)
    cpf = params[:cpf]
    password = params[:password]

    result = AuthService.login(cpf, password)

    if result
      render json: result, status: :ok
    else
      # Dispara o equivalente ao UnauthorizedException
      render json: { error: 'Credenciais inválidas ou usuário inativo.' }, status: :unauthorized
    end
  end
end