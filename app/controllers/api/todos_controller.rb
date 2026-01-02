module Api
  class TodosController < ApplicationController
    before_action :authenticate_user!
    before_action :set_todo, only: [:show, :update, :destroy]

    def index
      render json: current_user.todos.order(created_at: :desc)
    end

    def show
      render json: @todo
    end

    def create
      todo = current_user.todos.build(todo_params)
      if todo.save
        render json: todo, status: :created
      else
        render json: todo.errors, status: :unprocessable_entity
      end
    end

    def update
      if @todo.update(todo_params)
        render json: @todo
      else
        render json: @todo.errors, status: :unprocessable_entity
      end
    end

    def destroy
      @todo.destroy
      head :no_content
    end

    private

    def set_todo
      @todo = current_user.todos.find(params[:id])
    end

    def todo_params
      params.require(:todo).permit(:content, :completed)
    end
  end
end
