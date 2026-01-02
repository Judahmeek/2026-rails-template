# frozen_string_literal: true

# Rodauth application class that combines multiple Rodauth configurations.
class RodauthApp < Rodauth::Rails::App
  configure RodauthMain
  configure RodauthAdmin, :admin

  route do |r|
    rodauth.check_active_session
    rodauth(:admin).check_active_session

    r.rodauth # route rodauth requests
    r.rodauth(:admin)

    rodauth(:admin).require_two_factor_setup if rodauth(:admin).logged_in?

    rodauth(:admin).require_authentication if r.path.start_with?('/admin')
  end
end
