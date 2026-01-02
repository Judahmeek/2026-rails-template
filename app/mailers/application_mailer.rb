# frozen_string_literal: true

# Application mailer class that sets default configurations for all mailers in the application.
class ApplicationMailer < ActionMailer::Base
  default from: 'from@example.com'
  layout 'mailer'
end
