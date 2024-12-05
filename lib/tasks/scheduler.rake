# frozen_string_literal: true

desc 'This task is called by the Heroku scheduler add-on'
task content_sync: :environment do
  puts 'Updating feed...'
  ContentSync.new.run

  puts 'done.'
end

task content_summarization: :environment do
  puts 'Generate sumamarization...'

  ContentSummarization.new.run
  puts 'done.'
end
