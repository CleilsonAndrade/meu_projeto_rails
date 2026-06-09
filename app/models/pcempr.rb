# app/models/pcempr.rb
class Pcempr < ApplicationRecord
  self.table_name = "PCEMPR"
  self.primary_key = "MATRICULA"

  # Método equivalente ao seu isActive() do NestJS
  def active?
    situacao == 'A' # Assumindo que 'A' é Ativo no WinThor
  end
end