# app/controllers/application_controller.rb
class ApplicationController < ActionController::Base
  # Apenas uma proteção extra recomendada para APIs
  protect_from_forgery with: :null_session

  # O método current_user equivalente ao @CurrentUser() do NestJS
  attr_reader :current_user

  private

  # Este é o nosso "Guard"
  def authorize_request!
    header = request.headers['Authorization']
    token = header.split(' ').last if header
    
    begin
      # Usa o serviço JWT que criamos antes para validar e decodificar
      decoded = JsonWebToken.decode(token)
      
      # Busca o usuário no Oracle para garantir que ele ainda existe/está ativo
      @current_user = Pcempr.find(decoded[:registration])

      unless @current_user&.active?
        render json: { error: 'Usuário inativo ou não encontrado' }, status: :unauthorized
      end

    rescue JWT::DecodeError
      render json: { error: 'Token inválido ou expirado' }, status: :unauthorized
    rescue ActiveRecord::RecordNotFound
      render json: { error: 'Usuário não encontrado no banco' }, status: :unauthorized
    end
  end
end