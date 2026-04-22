class CartsController < ApplicationController
  allow_unauthenticated_access only: [ :show, :update_item, :remove_item, :clear ]

  def show
    load_cart_items
  end

  def update_item
    cart = cart_hash
    product_id = params[:product_id].to_s
    quantity = params[:quantity].to_i

    if quantity.positive?
      cart[product_id] = quantity
    else
      cart.delete(product_id)
    end

    session[:cart] = cart
    redirect_to cart_path, notice: "Cart updated."
  end

  def remove_item
    cart = cart_hash
    cart.delete(params[:product_id].to_s)
    session[:cart] = cart

    redirect_to cart_path, notice: "Item removed from cart."
  end

  def clear
    session[:cart] = {}
    redirect_to cart_path, notice: "Cart cleared."
  end

  private

  def cart_hash
    cart = session[:cart]
    return {} unless cart.is_a?(Hash)

    cart
  end

  def load_cart_items
    cart = cart_hash
    product_ids = cart.keys
    products_by_id = Product.where(id: product_ids).index_by { |product| product.id.to_s }

    @cart_items = cart.filter_map do |product_id, quantity|
      product = products_by_id[product_id.to_s]
      next unless product

      { product:, quantity: quantity.to_i }
    end

    @cart_total_items = @cart_items.sum { |item| item[:quantity] }
  end
end
