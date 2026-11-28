require "test_helper"
require "uri"

# Capybara 3.40 sends origin "*" to Storage.clearDataForOrigin, which Chrome 158 rejects.
# Scope the reset to the app origin visited by the browser, preserving per-test storage cleanup.
module ChromeStorageOriginForReset
  def reset!
    uri = URI.parse(browser.current_url)
    @storage_clear_origin = "#{uri.scheme}://#{uri.host}:#{uri.port}" if uri.host
    super
  ensure
    @storage_clear_origin = nil
  end

  def execute_cdp(command, params = {})
    if command == "Storage.clearDataForOrigin" && params[:origin] == "*" && @storage_clear_origin
      params = params.merge(origin: @storage_clear_origin)
    end

    super
  end
end

Capybara::Selenium::Driver::ChromeDriver.prepend(ChromeStorageOriginForReset)

class ApplicationSystemTestCase < ActionDispatch::SystemTestCase
  driven_by :selenium, using: :headless_chrome, screen_size: [ 1400, 1400 ]
end
