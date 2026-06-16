class Api::CategoriesController < ApplicationController
  def index
    categories = Category.all.order(:name)
    render json: categories
  end

  # FEATURE-001: Allow users to dynamically create custom categories.
  # If validation fails, it returns a 422 Unprocessable Entity with standard error messages.
  def create
    category = Category.new(category_params)

    if category.save
      render json: category, status: :created
    else
      render json: { errors: category.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def category_params
    params.require(:category).permit(:name)
  end
end