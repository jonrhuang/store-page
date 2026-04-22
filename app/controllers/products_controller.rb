class ProductsController < ApplicationController
  before_action :set_product, only: %i[ show edit update destroy add_to_cart ]
  allow_unauthenticated_access only: %i[ index show add_to_cart ]

  def index
    @products = Product.all
  end

  def show
    # @product = Product.find(params[:id])
  end

  def new
    @product = Product.new
  end

  def create
    @product = Product.new(product_params)
    if @product.save
      redirect_to @product
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    # @product = Product.find(params[:id])
  end

  def update
    # @product = Product.find(params[:id])
    if @product.update(product_params)
      redirect_to @product
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @product.destroy
    redirect_to products_path
  end

  def add_to_cart
    cart = session[:cart] || {}
    product_id = @product.id.to_s
    cart[product_id] = cart.fetch(product_id, 0) + 1
    session[:cart] = cart

    redirect_to products_path, notice: "#{@product.name} added to cart."
  end

  private
  def set_product
    @product = Product.find(params[:id])
  end

  def product_params
    params.expect(product: [ :name, :description, :featured_image, :inventory_count ])
  end
end
