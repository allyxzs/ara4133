# Command-line demo for ARA 4133 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4133"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4133.summary(lang)
puts Ara4133.privacy_note(lang)
puts
puts "== Ideas =="
Ara4133::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4133.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4133.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4133.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4133::Task.new("venue", true), Ara4133::Task.new("cake")]
guests = [Ara4133::Guest.new("Ana", 1, true), Ara4133::Guest.new("Bob", 1)]
moments = [Ara4133::Moment.new("19:00", "arrival"), Ara4133::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4133.tasks_done(tasks)}/#{tasks.size} (#{Ara4133.progress(Ara4133.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4133.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4133.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4133.budget_share(195.5, guests.size)}"
puts Ara4133.retrospective(moments, lang)
puts Ara4133.welcome("Allyson", lang)
