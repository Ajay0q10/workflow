class ApplicationController < ActionController::API

before_action :authorize_request
rescue_from ActiveRecord: :RecordNotFound, with: :record_not_found

private

def record_not_found(error)
    render json:{
        error: error.message
    }
end


def authorize_request
    # write code of authorize code
end
end
