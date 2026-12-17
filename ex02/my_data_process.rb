require 'json'

DISCARDED_COLUMNS = ["FirstName", "LastName", "UserName", "Coffee Quantity"].freeze

def my_data_process(param_1)
  return "{}" if param_1.nil? || param_1.empty?

  headers = param_1[0].split(",", -1)
  kept_indices = {}

  headers.each_with_index do |col_name, index|
    unless DISCARDED_COLUMNS.include?(col_name)
      kept_indices[col_name] = index
    end
  end

  grouped = {}
  kept_indices.each_key do |col_name|
    grouped[col_name] = {}
  end

  param_1[1..].each do |row|
    next if row.strip.empty?

    values = row.split(",", -1)
    kept_indices.each do |col_name, index|
      val = values[index]
      grouped[col_name][val] = (grouped[col_name][val] || 0) + 1
    end
  end

  grouped.to_json
end