class AddTestModeToSpreePaymentMethods < ActiveRecord::Migration[8.0]
  def change
    add_column :spree_payment_methods, :test_mode, :boolean
  end
end
