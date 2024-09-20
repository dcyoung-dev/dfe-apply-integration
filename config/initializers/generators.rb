Rails.application.config.generators do |g|
  g.test_framework :rspec, fixture: false
  g.helper false
  g.stylesheets false
  g.scaffold_stylesheet false
  g.template_engine :erb
end
