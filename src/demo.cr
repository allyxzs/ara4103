# Command-line demo for ARA 4103 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4103"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4103.summary(lang)
puts Ara4103.privacy_note(lang)
puts
puts "== Ideas =="
Ara4103::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4103.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4103.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4103.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4103::Task.new("venue", true), Ara4103::Task.new("cake")]
guests = [Ara4103::Guest.new("Ana", 1, true), Ara4103::Guest.new("Bob", 1)]
moments = [Ara4103::Moment.new("19:00", "arrival"), Ara4103::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4103.tasks_done(tasks)}/#{tasks.size} (#{Ara4103.progress(Ara4103.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4103.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4103.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4103.budget_share(195.5, guests.size)}"
puts Ara4103.retrospective(moments, lang)
puts Ara4103.welcome("Allyson", lang)
