# Command-line demo for ARA 5226 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5226"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5226.summary(lang)
puts Ara5226.privacy_note(lang)
puts
puts "== Ideas =="
Ara5226::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5226.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5226.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5226.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5226::Task.new("venue", true), Ara5226::Task.new("cake")]
guests = [Ara5226::Guest.new("Ana", 1, true), Ara5226::Guest.new("Bob", 1)]
moments = [Ara5226::Moment.new("19:00", "arrival"), Ara5226::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5226.tasks_done(tasks)}/#{tasks.size} (#{Ara5226.progress(Ara5226.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5226.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5226.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5226.budget_share(195.5, guests.size)}"
puts Ara5226.retrospective(moments, lang)
puts Ara5226.welcome("Allyson", lang)
