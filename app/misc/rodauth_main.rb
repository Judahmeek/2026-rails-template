# frozen_string_literal: true

require 'omniauth-google-oauth2'

# Main Rodauth configuration class.
class RodauthMain < RodauthBase
  configure do
    # List of authentication features that are loaded.
    enable :verify_account, :verify_account_grace_period,
           :confirm_password, :password_grace_period, :i18n, :remember

    # Specify the controller used for view rendering and CSRF verification.
    rails_controller { RodauthController }

    # Ask for password only when verifying the account.
    verify_account_set_password? false

    # Amount of time between asking for password for sensitive actions.
    password_grace_period 1.hour.to_i

    # Expire inactive sessions after 14 days.
    session_inactivity_deadline 14.days.to_i

    # Use our own mailer for sending emails.
    create_verify_account_email do
      RodauthMailer.verify_account(self.class.configuration_name, account_id, verify_account_key_value)
    end

    # Redirect to password confirmation dialog before these routes
    before_change_password_route    { require_password_authentication }
    before_change_login_route       { require_password_authentication }
    before_two_factor_manage_route  { require_password_authentication }
    before_two_factor_disable_route { require_password_authentication }

    # Validate custom fields in the create account form.
    before_create_account do
      throw_error_status(422, 'name', 'must be present') if param('name').empty?
      super()
    end

    # Perform additional actions after the account is created.
    after_create_account do
      Profile.create!(account_id: account_id, name: param('name'))
    end

    # Do additional cleanup after the account is closed.
    after_close_account do
      Profile.find_by!(account_id: account_id).destroy
    end

    # Redirect to wherever login redirects to after account verification.
    verify_account_redirect { login_redirect }

    after_omniauth_create_account do
      Profile.create!(account_id: account_id, name: omniauth_name)
    end

    # ==> Remember Feature
    # Remember all logged in users.
    after_login { remember_login }

    # Or only remember users that have ticked a "Remember Me" checkbox on login.
    # after_login { remember_login if param_or_nil("remember") }

    # Extend user's remember period when remembered via a cookie
    extend_remember_deadline? true

    # ==> Redirects
    # Redirect to home page after logout.
    logout_redirect '/'

    # Redirect to wherever login redirects to after account verification.
    verify_account_redirect { login_redirect }

    # Redirect to login page after password reset.
    reset_password_redirect { login_path }

    # ==> Deadlines
    # Change default deadlines for some actions.
    # verify_account_grace_period 3.days.to_i
    # reset_password_deadline_interval Hash[hours: 6]
    # verify_login_change_deadline_interval Hash[days: 2]
    # remember_deadline_interval Hash[days: 30]
  end
end
