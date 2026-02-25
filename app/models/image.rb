require 'securerandom'

class Image < ApplicationRecord
  before_create :set_random_key

  has_one_attached :file do |attachable|
    attachable.variant :transformed_file, preprocessed: true
  end

  def generate_variant(params)
    height = params.height || params.width
    file.variant(resize_to_limit: "#{params.width}x#{height}^",
                 background: "##{params.background}",
                 format: params.format).processed
  end

  private

  def set_random_key
    self.key = SecureRandom.alphanumeric(10)
  end
end
