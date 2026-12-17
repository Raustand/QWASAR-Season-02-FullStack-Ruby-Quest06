require 'date'

def age_bucket(age_str)
  age = age_str.to_i
  return "1->20" if age >= 1 && age <= 20
  return "21->40" if age >= 21 && age <= 40
  return "41->65" if age >= 41 && age <= 65
  return "66->99" if age >= 66 && age <= 99

  age_str
end

def time_of_day(timestamp_str)
  dt = DateTime.strptime(timestamp_str.strip, "%Y-%m-%d %H:%M:%S")
  hour = dt.hour

  return "morning" if hour >= 6 && hour <= 11
  return "afternoon" if hour >= 12 && hour <= 17
  return "evening" if hour >= 18 && hour <= 23

  timestamp_str
end

def my_data_transform(param_1)
  return [] if param_1.nil? || param_1.empty?

  lines = param_1.split("\n")
  result = [lines[0]]

  lines[1..].each do |line|
    next if line.strip.empty?

    cols = line.split(",", -1)
    cols[4] = cols[4].split("@", 2).last if cols[4]
    cols[5] = age_bucket(cols[5]) if cols[5]
    cols[9] = time_of_day(cols[9]) if cols[9]

    result << cols.join(",")
  end

  result
end