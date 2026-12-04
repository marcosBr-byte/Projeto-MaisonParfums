class AdicionarOfertaMercadoPagoAPedidos < ActiveRecord::Migration[8.1]
  def change
    add_column :pedidos, :pagamento_oferta, :jsonb
  end
end
