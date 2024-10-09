# frozen_string_literal: true

class DfE::Collection
  attr_reader :current_page, :previous_page, :next_page, :data, :first_page, :last_page

  def self.from_response(response, key:, type:)
    body = response.body

    new(
      data: body.fetch(key, []).map { |attrs| type.new(attrs) },
      next_page: body.dig("links", "next"), # this is a full url
      previous_page: body.dig("links", "prev"), # this is a full url
      current_page: body.dig("links", "self"), # this is a full url
      first_page: body.dig("links", "first"), # this is a full url
      last_page: body.dig("links", "last") # this is a full url
    )
  end

  def initialize(data:, next_page:, previous_page:, current_page:, first_page:, last_page:)
    @data = data
    @next_page = next_page
    @previous_page = previous_page
    @current_page = current_page
    @first_page = first_page
    @last_page = last_page
  end

  def more_pages
    return unless next_page.present?
    query = URI.parse(next_page).query || ""
    params = URI.decode_www_form(query).to_h

    params.fetch("page", nil).present?
  end
end
