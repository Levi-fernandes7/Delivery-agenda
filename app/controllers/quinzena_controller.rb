class QuinzenaController < ApplicationController
  def index
    @ano = params[:ano]&.to_i || Date.today.year
    @mes = params[:mes]&.to_i || Date.today.month
    @quinzena = params[:quinzena]&.to_i || (Date.today.day <= 15 ? 1 : 2)

    @entregas = RegistroDiario.da_quinzena(@ano, @mes, @quinzena)
    @cartoes = RegistroCartao.da_quinzena(@ano, @mes, @quinzena)

    @total_entregas = @entregas.sum(&:ganho_entregas)
    @total_cartoes = @cartoes.sum(&:ganho_total)
    @total_geral = @total_entregas + @total_cartoes

    @total_pecas_coletadas = @entregas.sum(&:pecas_coletadas)
    @total_pecas_entregues = @entregas.sum(&:pecas_entregues)
    @total_pendentes = @entregas.sum(&:pendentes)
    @total_km = @entregas.sum(&:km_rodados)
  end
end