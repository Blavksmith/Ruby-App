class PostsController < ApplicationController
  # Get Post
  def index
    @posts = Post.all
  end

  # Get Post detail
  # def show
  #   @post = Post.find([:id])
  # end

  def new
    @post = Post.new
  end

  def create
    @post = Post.new(post_params)

    if @post.save
      redirect_to @post, notice: "Post dibuat"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @post = Post.find(params[:id])
  end


  private

  def post_params
    params.require(:post).permit(:title, :body)
  end
end
