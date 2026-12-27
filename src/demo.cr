# Command-line demo for ARA 5268 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5268"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5268.summary(lang)
puts Ara5268.privacy_note(lang)
puts
puts "== Ideas =="
Ara5268::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5268.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5268.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5268.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5268::Task.new("venue", true), Ara5268::Task.new("cake")]
guests = [Ara5268::Guest.new("Ana", 1, true), Ara5268::Guest.new("Bob", 1)]
moments = [Ara5268::Moment.new("19:00", "arrival"), Ara5268::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5268.tasks_done(tasks)}/#{tasks.size} (#{Ara5268.progress(Ara5268.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5268.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5268.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5268.budget_share(195.5, guests.size)}"
puts Ara5268.retrospective(moments, lang)
puts Ara5268.welcome("Allyson", lang)
