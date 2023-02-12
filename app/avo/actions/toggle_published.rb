# frozen_string_literal: true

class TogglePublished < Avo::BaseAction
  self.name = 'Toggle published'
  # self.visible = -> do
  #   true
  # end

  def handle(**args)
    models, fields, current_user, resource = args.values_at(:models, :fields, :current_user, :resource) # rubocop:disable Lint/UselessAssignment

    models.each do |model|
      # Do something with your models.
    end
  end
end
