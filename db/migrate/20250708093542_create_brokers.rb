class CreateBrokers < ActiveRecord::Migration[7.2]
  def change
    create_table :brokers do |t|
      t.timestamps
    end
  end
end
