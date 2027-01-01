


class ItemsController < ApplicationController
    def index
        render json: Item.all, methods: :low_stock?
    end
end