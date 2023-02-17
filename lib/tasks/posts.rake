# frozen_string_literal: true

namespace :posts do
  desc 'This task will clean (squish and presence) the body of all posts'
  task clear_body: :environment do
    puts 'Clean posts body...'
    Post.all.each do |post|
      post.body = ActionController::Base.helpers.strip_tags(post.body_raw).squish.presence
      post.save!
    end

    puts 'done.'
  end
end
