class RegistrosDiariosController < ApplicationController
  before_action :set_registro, only: [:edit, :update, :destroy]

  def index
    @registros = RegistroDiario.order(data: :desc)
  end

  def show
  redirect_to registros_diarios_path
end

  def new
    @registro = RegistroDiario.new
  end

  def create
    @registro = RegistroDiario.new(registro_params)
    if @registro.save
      redirect_to registros_diarios_path, notice: "Registro salvo com sucesso!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @registro.update(registro_params)
      redirect_to registros_diarios_path, notice: "Registro atualizado com sucesso!"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @registro.destroy
    redirect_to registros_diarios_path, notice: "Registro removido com sucesso!"
  end

  private

  def set_registro
    @registro = RegistroDiario.find(params[:id])
  end

  def registro_params
    params.require(:registro_diario).permit(
      :data, :km_inicial, :km_final, :pecas_coletadas, :pecas_entregues
    )
  end
end