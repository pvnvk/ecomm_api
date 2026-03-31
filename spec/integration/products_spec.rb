require 'swagger_helper'

RSpec.describe 'Products API', type: :request do

  path '/products' do

    # 🔹 GET all
    get 'List all products' do
      tags 'Products'
      produces 'application/json'

      response '200', 'successful' do
        run_test!
      end
    end

    # 🔹 CREATE
    post 'Create a product' do
      tags 'Products'
      consumes 'application/json'
      produces 'application/json'

      parameter name: :product, in: :body, schema: {
        '$ref' => '#/components/schemas/product'
      }

      response '201', 'created' do
        let(:product) do
          {
            name: 'iPhone',
            description: 'Apple phone',
            price: 999.99,
            stock: 10,
            sku: "IPHONE-#{rand(1000)}"
          }
        end

        run_test!
      end
    end
  end

  path '/products/{id}' do
    parameter name: :id, in: :path, type: :integer

    # 🔹 GET ONE
    get 'Get a product' do
      tags 'Products'
      produces 'application/json'

      response '200', 'found' do
        let(:id) do
          Product.create!(
            name: 'Test',
            description: 'Test product',
            price: 10,
            stock: 5,
            sku: "T#{rand(1000)}"
          ).id
        end

        run_test!
      end
    end

    # 🔹 UPDATE
    put 'Update a product' do
      tags 'Products'
      consumes 'application/json'

      parameter name: :product, in: :body, schema: {
        type: :object,
        properties: {
          name: { type: :string },
          price: { type: :number }
        }
      }

      response '200', 'updated' do
        let(:id) do
          Product.create!(
            name: 'Old',
            description: 'Old product',
            price: 10,
            stock: 5,
            sku: "U#{rand(1000)}"
          ).id
        end

        let(:product) do
          {
            name: 'Updated Product',
            price: 20
          }
        end

        run_test!
      end
    end

    # 🔹 DELETE
    delete 'Delete a product' do
      tags 'Products'

      response '204', 'deleted' do
        let(:id) do
          Product.create!(
            name: 'Delete',
            description: 'To delete',
            price: 10,
            stock: 5,
            sku: "D#{rand(1000)}"
          ).id
        end

        run_test!
      end
    end
  end
end