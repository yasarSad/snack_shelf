class ItemsController < ApplicationController
  def index
    render json: Item.____
  end
end


class ItemsController < ApplicationController
    def index
        render json: Item.all
    end
end