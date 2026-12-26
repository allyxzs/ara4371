# Command-line demo for ARA 4371 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4371"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4371.summary(lang)
puts Ara4371.privacy_note(lang)
puts
puts "== Ideas =="
Ara4371::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4371.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4371.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4371.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4371::Task.new("venue", true), Ara4371::Task.new("cake")]
guests = [Ara4371::Guest.new("Ana", 1, true), Ara4371::Guest.new("Bob", 1)]
moments = [Ara4371::Moment.new("19:00", "arrival"), Ara4371::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4371.tasks_done(tasks)}/#{tasks.size} (#{Ara4371.progress(Ara4371.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4371.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4371.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4371.budget_share(195.5, guests.size)}"
puts Ara4371.retrospective(moments, lang)
puts Ara4371.welcome("Allyson", lang)
