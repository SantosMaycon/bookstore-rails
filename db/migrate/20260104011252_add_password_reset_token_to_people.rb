class AddPasswordResetTokenToPeople < ActiveRecord::Migration[5.2]
  def change
    add_column :people, :password_reset_token, :string
  end
end
