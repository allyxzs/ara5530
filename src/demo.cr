# Command-line demo for ARA 5530 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5530"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5530.summary(lang)
puts Ara5530.privacy_note(lang)
puts
puts "== Ideas =="
Ara5530::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5530.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5530.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5530.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5530::Task.new("venue", true), Ara5530::Task.new("cake")]
guests = [Ara5530::Guest.new("Ana", 1, true), Ara5530::Guest.new("Bob", 1)]
moments = [Ara5530::Moment.new("19:00", "arrival"), Ara5530::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5530.tasks_done(tasks)}/#{tasks.size} (#{Ara5530.progress(Ara5530.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5530.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5530.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5530.budget_share(195.5, guests.size)}"
puts Ara5530.retrospective(moments, lang)
puts Ara5530.welcome("Allyson", lang)
