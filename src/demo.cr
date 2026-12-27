# Command-line demo for ARA 5406 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5406"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5406.summary(lang)
puts Ara5406.privacy_note(lang)
puts
puts "== Ideas =="
Ara5406::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5406.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5406.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5406.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5406::Task.new("venue", true), Ara5406::Task.new("cake")]
guests = [Ara5406::Guest.new("Ana", 1, true), Ara5406::Guest.new("Bob", 1)]
moments = [Ara5406::Moment.new("19:00", "arrival"), Ara5406::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5406.tasks_done(tasks)}/#{tasks.size} (#{Ara5406.progress(Ara5406.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5406.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5406.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5406.budget_share(195.5, guests.size)}"
puts Ara5406.retrospective(moments, lang)
puts Ara5406.welcome("Allyson", lang)
