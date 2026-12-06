class CommentsController < ApplicationController
  before_action :set_idea
  before_action :set_comment, only: [:destroy]

  def create
    @comment = @idea.comments.build(comment_params)

    respond_to do |format|
      if @comment.save
        format.html { redirect_to idea_path(@idea), notice: "Comment was successfully created." }
      else
        format.html { redirect_to idea_path(@idea), alert: "Comment could not be created." }
      end
    end
  end

  def destroy
    @comment.destroy

    respond_to do |format|
      format.html { redirect_to idea_path(@idea), notice: "Comment was successfully destroyed." }
    end
  end

  private

  def set_idea
    @idea = Idea.find(params[:idea_id])
  end

  def set_comment
    @comment = @idea.comments.find(params[:id])
  end

  def comment_params
    params.require(:comment).permit(:user_name, :body)
  end
end
