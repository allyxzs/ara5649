# Command-line demo for ARA 5649 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5649"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5649.summary(lang)
puts Ara5649.privacy_note(lang)
puts
puts "== Ideas =="
Ara5649::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5649.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5649.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5649.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5649::Task.new("venue", true), Ara5649::Task.new("cake")]
guests = [Ara5649::Guest.new("Ana", 1, true), Ara5649::Guest.new("Bob", 1)]
moments = [Ara5649::Moment.new("19:00", "arrival"), Ara5649::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5649.tasks_done(tasks)}/#{tasks.size} (#{Ara5649.progress(Ara5649.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5649.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5649.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5649.budget_share(195.5, guests.size)}"
puts Ara5649.retrospective(moments, lang)
puts Ara5649.welcome("Allyson", lang)
