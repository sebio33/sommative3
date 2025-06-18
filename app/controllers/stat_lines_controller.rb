class StatLinesController < ApplicationController
  def index
    @stat_lines = StatLine.all
  end

  def show
    @stat_line = StatLine.find(params[:id])
  end

  def new
    @stat_line = StatLine.new
  end

  def create
    @stat_line = StatLine.new(stat_line_params)
    if @stat_line.save
      redirect_to @stat_line, notice: "Stat line created successfully."
    else
      render :new
    end
  end

  def edit
    @stat_line = StatLine.find(params[:id])
  end

  def update
    @stat_line = StatLine.find(params[:id])
    if @stat_line.update(stat_line_params)
      redirect_to @stat_line, notice: "Stat line updated successfully."
    else
      render :edit
    end
  end

  def destroy
    @stat_line = StatLine.find(params[:id])
    @stat_line.destroy
    redirect_to stat_lines_path, notice: "Stat line deleted."
  end

  private

  def stat_line_params
    params.require(:stat_line).permit(:points, :assists, :rebounds, :player_id, :game_id)
  end
end
