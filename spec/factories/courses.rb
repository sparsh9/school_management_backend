
FactoryBot.define do
  factory :course do
    name { "Computer Science" }
    description { "CS course" }
    association :school
  end
end
