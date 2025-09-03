# frozen_string_literal: true

module ForecastsHelper
  def level_item(title:, value:)
    content_tag :div, class: 'level-item has-text-centered' do
      content_tag :div do
        concat(content_tag(:p, title, class: 'heading'))
        concat(content_tag(:p, value, class: 'title'))
      end
    end
  end
end
