# app/overrides/information_form_patch.rb

Rails.application.config.to_prepare do
  if defined?(Decidim::Verifications::IdDocuments::InformationForm)
    Decidim::Verifications::IdDocuments::InformationForm.class_eval do
      # Clear previous validations for document_number
      _validators[:document_number].clear

      _validate_callbacks.delete_if do |callback|
        callback.raw_filter.respond_to?(:attributes) &&
          callback.raw_filter.attributes.include?(:document_number)
      end

      # Add new validation: exactly 8 digits
      validates :document_number,
                format: { with: /\A\d{8}\z/, message: I18n.t("errors.messages.eight_digits_only") },
                presence: true
    end
  end
end
