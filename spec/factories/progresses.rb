FactoryBot.define do
  factory :progress do
    association :student, factory: [:user, :student]
    association :batch
    percentage_completed { 50 }
  end
end

