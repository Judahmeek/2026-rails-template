# frozen_string_literal: true

source 'https://rubygems.org'

# ==== Core Rails gems
gem 'bootsnap', '~> 1.20', require: false
gem 'cssbundling-rails', '~> 1.4'
gem 'image_processing', '~> 1.2' # Use Active Storage variants [https://guides.rubyonrails.org/active_storage_overview.html#transforming-images]
gem 'jsbundling-rails', '~> 1.3'
gem 'propshaft', '~> 1.3' # The modern asset pipeline for Rails
gem 'puma', '~> 7.1'
gem 'rails', '~> 8.1.1'
gem 'solid_cable', '~> 3.0'
gem 'solid_cache', '~> 1.0'
gem 'solid_queue', '~> 1.2'
gem 'stimulus-rails', '~> 1.3' # Hotwire's modest JavaScript framework [https://stimulus.hotwired.dev]
gem 'thruster', '~> 0.1.17', require: false # Add HTTP asset caching/compression and X-Sendfile acceleration to Puma [https://github.com/basecamp/thruster/]
gem 'turbo-rails', '~> 2.0' # Hotwire's SPA-like page accelerator [https://turbo.hotwired.dev]

# ==== User authentication and authorization
gem 'argon2', '~> 2.3', require: false # Used by Rodauth for password hashing
gem 'omniauth-google-oauth2', '~> 1.2' # for Google OAuth2 support
gem 'rodauth-omniauth', '~> 0.6.2' # for Omniauth support in Rodauth
gem 'rodauth-pwned', '~> 0.2.1' # for checking passwords against the Have I Been Pwned database
gem 'rodauth-rails', '~> 2.1' # main Rodauth gem for Rails integration
gem 'rotp', '~> 6.3' # for generating and verifying TOTP codes
gem 'rqrcode', '~> 3.2' # for generating QR codes
gem 'sequel-activerecord_connection', '~> 2.0', require: false # Enables Sequel to use Active Record's database connection
gem 'tilt', '~> 2.4', require: false # Used by Rodauth for rendering built-in view and email templates
gem 'webauthn', '~> 3.4' # for WebAuthn/FIDO2 support
# gem 'pundit', '~> 2.5' # authorization
# gem 'rolify', '~> 6.0' # roles

# ==== Views and Forms
# gem "simple_form", '~> 5.4' # forms
# gem "slim-rails", '~> 4.0' # slim templating engine
# gem "inline_svg", '~> 1.10' # allows for using svg assets inline in HTML

#==== Admin dashboard
# gem 'administrate', '~> 1.0' # admin dashboard
# gem 'administrate-field-active_storage', '~> 1.0' # Active Storage support for Administrate

# ==== Middleware
# gem 'browser', '~> 6.2' # header only detection
# gem 'legitbot', '~> 1.12' # good bots detection by header and IP address
# gem 'rack-attack', '~> 6.8' # For blocking & throttling abusive requests
# gem 'rack-brotli', '~> 2.0' # compresses Rack responses using Google's Brotli compression algorithm
# gem 'rack-canonical-host', '~> 1.3' # automatic redirect to our chosen canonical host name
# gem 'rack-cors', '~> 3.0', require: 'rack/cors' # CORS for CDN assets

# ==== Logging
# gem 'lograge', '~> 0.14' # make rails logs more concise
# gem 'oink', '~> 0.10' # add memory usage to rails logs

# ==== Rails add-ons
# gem 'figaro', '~> 1.3' # app configuration through ENV variable
# gem 'gon', '~> 6.6' # pass variables from rails to javascript
# gem 'invisible_captcha', '~> 2.3' # honeypot spam protection
# gem 'pagy', '~> 43.2' # paginator
# gem 'pretender', '~> 0.6.0' # Impersonate normal users
# gem 'strip_attributes', '~> 2.0' # automatically strip leading and trailing whitespace from model attributes

# ==== Email
# gem 'mail', '~> 2.9' # composing and parsing emails
# gem 'mjml-rails', '4.16' # NOTE: updated manually, because it needs to be in sync with root package.json

# ==== Models and Controllers
# gem 'activestorage-validator', '~> 0.5' # validations for Active Storage attachments
# gem 'attr_extras', '~> 7.1' # Remove some boilerplate codes. It has attributes helpers and `method_object`.
# gem 'draper', '~> 4.0' # decorators for models
# gem 'enumerize', '~> 2.8' # enum support for activerecord
# gem 'friendly_id', '~> 5.6' # human readable slugs for activerecord models
# gem 'responders', '~> 3.2' # responders for controllers

# ==== Performance Utilities
# gem 'currencies', '~> 0.4', require: 'iso4217' # to get currency symbols
# gem 'flamegraph'
# gem 'get_process_mem'
# gem 'jstreamer' # hi-speed json streaming parser
# gem 'memoized', '~> 1.1' # maintained replacement of memoist gem
# gem 'memory_profiler'
# gem 'oj' # hi-speed json parsing and serializing
# gem 'ox' # hi-speed xml parsing
# gem 'rack-mini-profiler', require: false # enable with RACK_MINI_PROFILER_ENABLED
# gem 'stackprof'

# ==== Database
gem 'activerecord-postgres_enum', '~> 2.1' # Postgres Enum support for ActiveRecord
# gem 'migration_data', '~> 0.6' # enhanced migrations and ability to test them
gem 'pg', '~> 1.6' # postgresql
# gem 'pgcli-rails', '~> 0.10' # provides command `bin/rails pgcli`
# gem 'pghero', '~> 3.7'
# gem 'pg_query', '~> 6.1' # used by pghero for better query stats
# gem 'pg_search', '~> 2.3' # full text search support
# gem 'rails-pg-extras', '~> 5.6' # extra postgresql performance insights
gem 'strong_migrations', '~> 2.5' # Catch unsafe migrations in development
# gem 'with_advisory_lock', '~> 7.0' # distributed locks using Postgresql advisory locks

# ==== Third-party packages
gem 'aws-sdk-s3', '~> 1.210', require: false # for Active Storage service
# gem 'paypal-sdk-rest', '~> 1.7' # paypal api
gem 'phony', '~> 3.0' # phone number formatting and validation
gem 'sentry-rails', '~> 6.2'
# gem 'stripe', '~> 18.1' # stripe api
# gem 'twilio-ruby', '~> 7.9' # sms notifications

# NOTE: always put all production gems to staging to avoid issues on upgrades
group :staging, :production do
  gem 'rack-timeout', '~> 0.7' # terminate requests that are taking too long
end

group :development, :test do # rubocop:disable Metrics/BlockLength
  gem 'awesome_print' # pretty print ruby objects
  gem 'brakeman', require: false
  gem 'bullet', '~> 8.1' # Catch n+1 queries
  gem 'bundler-audit', require: false
  gem 'capybara', '~> 3.0' # acceptance test framework
  gem 'factory_bot_rails'
  gem 'faker', '~> 3.5' # generate fake data
  gem 'pry', '~> 0.15' # an IRB alternative and runtime developer console
  gem 'pry-byebug', '~> 3.12.0' # Call 'byebug' anywhere in the code to stop execution and get a debugger console
  gem 'pry-doc'
  gem 'pry-rails'
  gem 'pry-rescue'
  gem 'pry-stack_explorer'
  gem 'rainbow' # Warning. Do not change to colorize gem as that conflicts with Rubocop
  gem 'rspec-rails'
  gem 'spring' # Spring speeds up development by keeping your application running in the background.
  gem 'spring-commands-rspec'

  gem 'cypress-on-rails' # https://github.com/shakacode/cypress-on-rails (!there is another repo of the same name)
  gem 'rspec_api_documentation'
  # gem 'rspec_junit_formatter' # See https://circleci.com/docs/test-metadata/#rspec

  # NOTE: linter tools versions are updated manually, because they always require code changes
  # Bump all rubocop plugins versions alltogather with rubocop and slim_lint
  gem 'lefthook' # git hooks manager
  gem 'rubocop', '1.82.1', require: false
  gem 'rubocop-ast', '1.49.0', require: false
  gem 'rubocop-capybara', '2.22.1', require: false
  gem 'rubocop-factory_bot', '2.28.0', require: false
  gem 'rubocop-performance', '1.26.0', require: false
  gem 'rubocop-rails', '2.34.3', require: false
  gem 'rubocop-rake', '0.7.1', require: false
  gem 'rubocop-rspec', '3.9.0', require: false
  gem 'rubocop-rspec_rails', '2.32.0', require: false
  gem 'rubocop-thread_safety', '0.7.3', require: false
  gem 'slim_lint', '0.33.0', require: false
end

group :development do
  gem 'annotaterb', '~> 4.20' # auto annotate models, routes, etc.
  gem 'better_errors' # better error pages
  gem 'listen'
  gem 'sqlite3', '~> 2.9' # for compatibility between rodauth-rails and annotaterb
  # gem 'squasher' # Compresses old ActiveRecord migrations
  gem 'web-console' # Access an IRB console on exception pages or by using <%= console %> in views
end

group :test do
  gem 'codecov', require: false
  gem 'coderay' # RSpec syntax highlighting in terminal
  gem 'database_cleaner' # cypress uses it for cleaning
  gem 'rspec-retry'
  gem 'table_print' # pretty print ruby objects in tables
  gem 'warning' # suppress warnings

  # --- system specs
  gem 'capybara-slow_finder_errors'
  gem 'selenium-webdriver'
  gem 'show_me_the_cookies'

  # --- mocks and stubs
  gem 'fakefs', require: 'fakefs/safe'
  gem 'puffing-billy' # client side HTTP mocking
  gem 'vcr' # record http interactions and replay
  gem 'webmock' # http mocking

  # --- matchers
  gem 'db-query-matchers'
  gem 'rails-controller-testing'
  gem 'shoulda-matchers', require: false # test assertion helpers
end

# ==== Optional
# improve log format, and adds an optional "Exception" parameter to the warn() and error() methods to print a stack
# trace automatically
# gem "better_logging"
# gem "rails_db"
