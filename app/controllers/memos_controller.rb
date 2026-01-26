class MemosController < ApplicationController
  before_action :set_memo, only: [:edit, :update, :destroy]

  def index
    @memos = Memo.order(created_at: :desc)
  end

  def new
    @memo = Memo.new
  end

  def create
    @memo = Memo.new(memo_params)
    if @memo.save
      redirect_to memos_path
    else
      render :new
    end
  end

  def edit
  end

  def update
    if @memo.update(memo_params)
      redirect_to memos_path, notice: "更新しました"
    else
      render :edit
    end
  end

  def destroy
    @memo.destroy
    redirect_to memos_path, notice: "削除しました"
  end

  def by_date
    if params[:date].present?
      date = Date.parse(params[:date])
      @memos = Memo.where(created_at: date.beginning_of_day..date.end_of_day)
                   .order(created_at: :desc)
    else
      @memos = Memo.none
    end
  end

  private

  def set_memo
    @memo = Memo.find(params[:id])
  end

  def memo_params
    params.require(:memo).permit(:title, :body)
  end
end