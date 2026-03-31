require 'rails_helper'

RSpec.configure do |config|
  config.openapi_root = Rails.root.join('swagger').to_s

  config.openapi_specs = {
    'v1/swagger.json' => {
      openapi: '3.0.1',
      info: {
        title: 'Ecomm API',
        version: 'v1'
      },
      paths: {},
      components: {
        schemas: {
          product: {
            type: :object,
            properties: {
              id: { type: :integer },
              name: { type: :string },
              description: { type: :string },
              price: { type: :number },
              stock: { type: :integer },
              sku: { type: :string }
            }
          }
        }
      }
    }
  }

  config.openapi_format = :json
end