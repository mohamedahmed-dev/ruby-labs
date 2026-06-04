puts "How many scores?"
n = gets.chomp.to_i
scores = []

for i in 1..n
  puts "Enter score #{i}: "
  score = gets.chomp.to_f
  while score < 0 || score > 100
    puts "please enter a number between 0 and 100"
    puts "Enter score #{i}: "
    score = gets.chomp.to_f
  end
  scores << score
  end



avg = scores.sum / scores.length

grade = if avg >= 90 then "A"
        elsif avg >= 80 then "B"
        elsif avg >= 70 then "C"
        elsif avg >= 60 then "D"
        else "F"
 end

puts "Results:"
puts "Average: #{avg}"
puts "Grade: #{grade}"
puts "Highest: #{scores.max}"
puts "Lowest: #{scores.min}"
