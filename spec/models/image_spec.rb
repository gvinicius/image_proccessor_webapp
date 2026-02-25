require 'rails_helper'

RSpec.describe Image, type: :model do
  describe '#file' do
    subject { create(:image).file }

   it { is_expected.to be_an_instance_of(ActiveStorage::Attached::One) }
 end
end
