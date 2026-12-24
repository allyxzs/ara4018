# Command-line demo for ARA 4018 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4018"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4018.summary(lang)
puts Ara4018.privacy_note(lang)
puts
puts "== Ideas =="
Ara4018::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4018.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4018.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4018.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4018::Task.new("venue", true), Ara4018::Task.new("cake")]
guests = [Ara4018::Guest.new("Ana", 1, true), Ara4018::Guest.new("Bob", 1)]
moments = [Ara4018::Moment.new("19:00", "arrival"), Ara4018::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4018.tasks_done(tasks)}/#{tasks.size} (#{Ara4018.progress(Ara4018.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4018.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4018.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4018.budget_share(195.5, guests.size)}"
puts Ara4018.retrospective(moments, lang)
puts Ara4018.welcome("Allyson", lang)
