# app/controllers/spree/admin/payment_methods_controller_decorator.rb
module Spree
  module Admin
    module PaymentMethodsControllerDecorator
      private

      def permitted_resource_params
        params.require(:payment_method).permit(
          :type,
          :name,
          :description,
          :active,
          :display_on,
          :auto_capture,
          :test_mode, # <-- add this line
          preferences: {}
        )
      end
    end
  end
end

Spree::Admin::PaymentMethodsController.prepend(
  Spree::Admin::PaymentMethodsControllerDecorator
)
