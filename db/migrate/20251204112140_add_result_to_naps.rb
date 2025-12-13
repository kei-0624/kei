class AddResultToNaps < ActiveRecord::Migration[7.2]
  def change
    add_column :naps, :result, :string
  end
end
