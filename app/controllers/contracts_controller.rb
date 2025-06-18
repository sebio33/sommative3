class ContractsController < ApplicationController
  def index
    @contracts = Contract.includes(:player, :team).all
  end

  def show
    @contract = Contract.find(params[:id])
  end
end


