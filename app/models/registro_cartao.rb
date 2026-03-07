class RegistroCartao < ApplicationRecord
  VALOR_POR_CARTAO = 2.0

  validates :data, presence: true
  validates :quantidade, numericality: { greater_than: 0 }

  def ganho_total
    quantidade * VALOR_POR_CARTAO
  end

  def self.da_quinzena(ano, mes, quinzena)
    if quinzena == 1
      inicio = Date.new(ano, mes, 1)
      fim = Date.new(ano, mes, 15)
    else
      inicio = Date.new(ano, mes, 16)
      fim = Date.new(ano, mes, -1)
    end
    where(data: inicio..fim).order(:data)
  end
end