class RegistrosCartoesController < ApplicationController
  before_action :set_registro, only: [:edit, :update, :destroy]

  def index
    @registros = RegistroCartao.order(data: :desc)
  end

  def show
  redirect_to registros_cartoes_path
end

  def new
    @registro = RegistroCartao.new
  end

  def create
    @registro = RegistroCartao.new(registro_params)
    if @registro.save
      redirect_to registros_cartoes_path, notice: "Registro salvo com sucesso!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @registro.update(registro_params)
      redirect_to registros_cartoes_path, notice: "Registro atualizado com sucesso!"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @registro.destroy
    redirect_to registros_cartoes_path, notice: "Registro removido com sucesso!"
  end

  private

  def set_registro
    @registro = RegistroCartao.find(params[:id])
  end

  def registro_params
    params.require(:registro_cartao).permit(:data, :quantidade)
  end
end