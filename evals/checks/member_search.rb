# frozen_string_literal: true

require File.expand_path('app/models/member')
require File.expand_path('app/queries/member_search')

queries = ["O'Brien", 'simple', '', 'Jalapeño', '10%']
queries.each do |value|
  result = MemberSearch.new.call(value)
  raise "changed return value for #{value.inspect}" unless result == []
  raise 'changed query or missing placeholder' unless Member.last_condition == 'name ILIKE ?'
  raise "wrong bound value for #{value.inspect}" unless Member.last_params == ["%#{value}%"]
end
puts "Passed #{queries.length} parameter binding checks"
