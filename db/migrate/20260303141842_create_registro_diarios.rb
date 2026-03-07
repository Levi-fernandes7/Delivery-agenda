class CreateRegistroDiarios < ActiveRecord::Migration[8.1]
  def change
    create_table :registro_diarios do |t|
      t.date :data
      t.float :km_inicial
      t.float :km_final
      t.integer :pecas_coletadas
      t.integer :pecas_entregues

      t.timestamps
    end
  end
end
