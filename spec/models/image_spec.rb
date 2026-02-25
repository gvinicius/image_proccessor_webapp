require 'rails_helper'

RSpec.describe Image, type: :model do
  describe '#key' do
    subject(:image) { create(:image) }

    it 'has a valid key' do
      expect(image.key).not_to be_nil
      expect(image.key.class).to eq(String)
    end
  end

  describe '#file' do
    subject(:image) { create(:image).file }

   it { is_expected.to be_an_instance_of(ActiveStorage::Attached::One) }
 end

  describe '#generate_variant' do
    subject(:image) { create(:image) }
    let(:params) do
      {
        background:"%23033",
        format:"jpg",
        width:"600"
      }
    end

    it 'has a valid key' do
      image.generate_variant(params)

      expect(image.file.variant(:transformed_file)).to be_present
    end
  end
end
