class AuthController < ApplicationController
	def signup
    user = User.create!(user_params)
    token = encode_token(user.id)
    render json: { token: token }
  end

  def login
    user = User.find_by(email: params[:email])
    if user&.authenticate(params[:password])
      render json: { token: encode_token(user.id) }
    else
      render json: { error: "Invalid credentials" }, status: :unauthorized
    end
  end

  private

  def user_params
    params.permit(:email, :password)
  end

  def encode_token(user_id)
    JWT.encode({ user_id: user_id }, "SECRET_KEY")
  end
end
