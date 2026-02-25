class AddKeyToImages < ActiveRecord::Migration[8.1]
  def change
    add_column :images, :key, :string
  end
end
