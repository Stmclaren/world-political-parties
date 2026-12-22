module Api
  class CountriesController < ActionController::API
    before_action :authenticate_bot!

    def index
      countries = Country.tracked.select(:id, :name, :search_keywords, :latest_article_url)

      render json: countries.map { |c|
        {
          id: c.id,
          name: c.name,
          search_terms: c.all_search_terms,
          latest_article_url: c.latest_article_url
        }
      }
    end

    def update
      country = Country.find(params[:id])

      if country.update(article_params)
        render json: { status: "updated", id: country.id }, status: :ok
      else
        render json: { errors: country.errors.full_messages }, status: :unprocessable_entity
      end
    end

    private

    def article_params
      params.require(:country).permit(
        :latest_article_title,
        :latest_article_url,
        :latest_article_summary,
        :latest_article_outlet,
        :latest_article_published_at
      )
    end

    def authenticate_bot!
      expected_token = ENV["N8N_API_TOKEN"]
      provided_token = request.headers["COHERE-Api-Token"]

      unless expected_token.present? && ActiveSupport::SecurityUtils.secure_compare(provided_token.to_s, expected_token)
        render json: { error: "Unauthorized" }, status: :unauthorized
      end
    end
  end
end
