Given /^the following movies exist:$/ do |movies_table|
  movies_table.hashes.each do |movie|
    Movie.create!(movie)
  end
end

Given /^I check the following ratings: (.*)$/ do |ratings_list|
  ratings_list.split(',').map(&:strip).each do |rating|
    check("ratings_#{rating}")
  end
end

Given /^I uncheck the following ratings: (.*)$/ do |ratings_list|
  ratings_list.split(',').map(&:strip).each do |rating|
    uncheck("ratings_#{rating}")
  end
end

Given /^I check all ratings$/ do
  Movie.all_ratings.each do |rating|
    check("ratings_#{rating}")
  end
end

Then /^I should see all of the movies$/ do
  rows = page.all('table#movies tbody tr').count
  expect(rows).to eq(Movie.count)
end

Then /^I should see "([^"]*)" before "([^"]*)"$/ do |first, second|
  first_pos = page.body.index(first)
  second_pos = page.body.index(second)
  expect(first_pos).to be < second_pos
end
