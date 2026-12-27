# Command-line demo for ARA 5298 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5298"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5298.summary(lang)
puts Ara5298.privacy_note(lang)
puts
puts "== Ideas =="
Ara5298::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5298.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5298.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5298.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5298::Task.new("venue", true), Ara5298::Task.new("cake")]
guests = [Ara5298::Guest.new("Ana", 1, true), Ara5298::Guest.new("Bob", 1)]
moments = [Ara5298::Moment.new("19:00", "arrival"), Ara5298::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5298.tasks_done(tasks)}/#{tasks.size} (#{Ara5298.progress(Ara5298.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5298.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5298.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5298.budget_share(195.5, guests.size)}"
puts Ara5298.retrospective(moments, lang)
puts Ara5298.welcome("Allyson", lang)
