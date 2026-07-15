class MemosController < ApplicationController
  before_action :set_memo, only: [:edit, :update]

  # 継続中メモ一覧
  def index
    @memos = current_user.memos.active.order(created_at: :desc)
  end

  # 完了メモ一覧
  def completed
    @memos = current_user.memos.completed.order(updated_at: :desc)
  end

  # メモ登録フォーム
  def new
    @memo = current_user.memos.build
  end

  # メモ作成処理
  def create
    @memo = current_user.memos.build(memo_params)

    if @memo.save
      redirect_to memos_path, notice: "メモを作成しました"
    else
      render :new, status: :unprocessable_entity
    end
  end

  # メモ編集フォーム
  def edit
  end

  # メモ更新処理
  def update
    if @memo.update(memo_params)
      redirect_to memos_path, notice: "メモを更新しました"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  # 自ユーザーのメモのみ取得
  def set_memo
    @memo = current_user.memos.find(params[:id])
  end

  # Strong Parameters
  def memo_params
    params.require(:memo).permit(:content, :due_date, :status)
  end
end
