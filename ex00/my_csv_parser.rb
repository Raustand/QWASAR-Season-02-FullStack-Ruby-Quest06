def my_csv_parser(param_1, param_2)
    return [] if param_1.nil? || param_1.empty?
  
    param_1.split("\n").map do |line|
      line.split(param_2, -1)
    end
end