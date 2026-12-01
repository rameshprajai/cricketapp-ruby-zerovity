class UserMailer < ActionMailer::Base
  default from: -> { Rails.configuration.x.club[:mail_from] }
  layout false

  def password_setup(user)
    @user = user
    @url = password_setup_url(user.generate_token_for(:password_setup))
    subject = user.activated? ? "Reset your password" : "Activate your account"
    Rails.logger.info("Password setup link: #{@url}") if Rails.env.development?
    mail to: user.email, subject: subject
  end
end
