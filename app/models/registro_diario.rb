class RegistroDiario < ApplicationRecord
  VALOR_POR_PECA = 3.0

  validates :data, presence: true
  validates :pecas_coletadas, numericality: { greater_than_or_equal_to: 0 }
  validates :pecas_entregues, numericality: { greater_than_or_equal_to: 0 }
  validates :km_inicial, :km_final, numericality: { greater_than_or_equal_to: 0 }
  validate :entregues_nao_pode_ser_maior_que_coletadas
  validate :km_final_nao_pode_ser_menor_que_inicial

  def pendentes
    pecas_coletadas - pecas_entregues
  end

  def km_rodados
    km_final - km_inicial
  end

  def ganho_entregas
    pecas_entregues * VALOR_POR_PECA
  end

  def ganho_por_km
    return 0 if km_rodados.zero?
    (ganho_entregas / km_rodados).round(2)
  end

  def ganho_total
    ganho_entregas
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

  private

  def entregues_nao_pode_ser_maior_que_coletadas
    if pecas_entregues && pecas_coletadas && pecas_entregues > pecas_coletadas
      errors.add(:pecas_entregues, "não pode ser maior que as coletadas")
    end
  end

  def km_final_nao_pode_ser_menor_que_inicial
    if km_final && km_inicial && km_final < km_inicial
      errors.add(:km_final, "não pode ser menor que o km inicial")
    end
  end
end