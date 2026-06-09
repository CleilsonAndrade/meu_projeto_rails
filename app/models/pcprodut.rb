class Pcprodut < ApplicationRecord
  # Informa ao Rails o nome exato da tabela no Oracle (por padrão o Rails procuraria "produtos")
  self.table_name = "PCPRODUT"
  
  # Se a chave primária no Oracle não se chamar apenas "id", você precisa avisar o Rails:
  self.primary_key = "CODPROD"
end
