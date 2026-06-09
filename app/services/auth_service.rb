# app/services/auth_service.rb
class AuthService
  def self.login(cpf, password_plain)
    clean_cpf = cpf.to_s.gsub(/\D/, '')
    safe_password = password_plain.to_s.strip.upcase

    # Tradução do QueryBuilder do TypeORM para ActiveRecord
    employee = Pcempr.where("REGEXP_REPLACE(CPF, '[^0-9]', '') = ?", clean_cpf)
                     .where("SENHABD = CRYPT(?, NOME_GUERRA)", safe_password)
                     .first

    # Validação do seu auth.service.ts
    if employee.nil? || !employee.active?
      Rails.logger.warn("Tentativa de login falha (CPF/Senha incorretos ou inativo): #{cpf}")
      return nil
    end

    Rails.logger.info("Usuário #{employee.nome_guerra} autenticado com sucesso via WinThor CRYPT!")

    # Montando o payload exatamente igual ao seu NestJS
    payload = {
      sub: employee.cpf,
      registration: employee.matricula,
      branch: employee.codfilial,
      role: "#{employee.codsetor}_#{employee.areaatuacao}" 
    }

    # Retorna o Hash de resposta
    {
      access_token: JsonWebToken.encode(payload),
      user: {
        cpf: employee.cpf,
        name: employee.nome_guerra,
        registration: employee.matricula,
        branch: employee.codfilial,
        role: "#{employee.codsetor}_#{employee.areaatuacao}"
      }
    }
  end
end