class CreateRegistroCartaos < ActiveRecord::Migration[8.1]
  def change
    create_table :registro_cartaos do |t|
      t.date :data
      t.integer :quantidade

      t.timestamps
    end
  end
end
