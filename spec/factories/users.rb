
FactoryBot.define do
  factory :user do
    name { "User" }
    email { Faker::Internet.unique.email }
    password { "password" }

    trait :admin do
      role { :admin }
      school { nil }
    end

    trait :school_admin do
      role { :school_admin }
      association :school
    end

    trait :student do
      role { :student }
      association :school
    end
  end
end
