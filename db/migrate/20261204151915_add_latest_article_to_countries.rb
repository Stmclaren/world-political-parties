class AddLatestArticleToCountries < ActiveRecord::Migration[8.1]
  def change
    add_column :countries, :latest_article_title, :string
    add_column :countries, :latest_article_url, :string
    add_column :countries, :latest_article_summary, :text
    add_column :countries, :latest_article_outlet, :string
    add_column :countries, :latest_article_published_at, :datetime
    add_column :countries, :search_keywords, :jsonb
  end
end
