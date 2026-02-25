require 'rails_helper'

RSpec.describe "Images", type: :request do
  describe "root /id to show" do
    let(:image) { create(:image) }
    before do
      image.save!
    end

    it 'returns the image file' do
      get "/#{image.key}"

      expect(response).to have_http_status(:success)
      expect(response.content_type).to eq('image/png')
    end
  end

  describe "GET to generate_variant" do
    let(:image) { create(:image) }
    before do
      image.save!
    end

    it 'returns the image file' do
      get "/cdn-cgi/image/background=%23033,format=jpg,width=600/#{image.key}"

      expect(response).to have_http_status(:success)
      expect(response.content_type).to eq('image/jpg')
    end
  end
end
