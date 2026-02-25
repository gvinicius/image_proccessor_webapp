require 'securerandom'

class Image < ApplicationRecord
  before_create :set_random_key

  has_one_attached :file do |attachable|
    attachable.variant :transformed_file, preprocessed: false
  end

  def generate_variant(params)
    height = params[:height] || params[:width]
    file.variant(transformed_file: { resize: "#{params[:width]}x#{height}^",
                 background: params[:background].sub('%', '#'),
                 format: params[:format].to_sym })

  end

  private

  def set_random_key
    self.key = SecureRandom.alphanumeric(10)
  end
end
