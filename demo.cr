# Command-line demo for ARA 5531 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5531"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5531.summary(lang)
puts Ara5531.privacy_note(lang)
puts
puts "== Ideas =="
Ara5531::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5531.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5531.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5531.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5531::Task.new("venue", true), Ara5531::Task.new("cake")]
guests = [Ara5531::Guest.new("Ana", 1, true), Ara5531::Guest.new("Bob", 1)]
moments = [Ara5531::Moment.new("19:00", "arrival"), Ara5531::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5531.tasks_done(tasks)}/#{tasks.size} (#{Ara5531.progress(Ara5531.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5531.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5531.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5531.budget_share(195.5, guests.size)}"
puts Ara5531.retrospective(moments, lang)
puts Ara5531.welcome("Allyson", lang)
