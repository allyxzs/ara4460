# Command-line demo for ARA 4460 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4460"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4460.summary(lang)
puts Ara4460.privacy_note(lang)
puts
puts "== Ideas =="
Ara4460::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4460.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4460.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4460.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4460::Task.new("venue", true), Ara4460::Task.new("cake")]
guests = [Ara4460::Guest.new("Ana", 1, true), Ara4460::Guest.new("Bob", 1)]
moments = [Ara4460::Moment.new("19:00", "arrival"), Ara4460::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4460.tasks_done(tasks)}/#{tasks.size} (#{Ara4460.progress(Ara4460.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4460.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4460.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4460.budget_share(195.5, guests.size)}"
puts Ara4460.retrospective(moments, lang)
puts Ara4460.welcome("Allyson", lang)
