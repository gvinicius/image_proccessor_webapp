FactoryBot.define do
  factory :image do
    file { Rack::Test::UploadedFile.new('spec/test.png', 'image/png') }
  end
end
