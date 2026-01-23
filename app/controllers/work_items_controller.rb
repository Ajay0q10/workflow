class WorkItemsController < ApplicationController

def index 
    work_items =WorkItem.all
    render json: work_items
end

def show
    work_item = WorkItem.find(params[:id])
    render json: work_item
end

def create
    work_item = WorkItem.new(work_item_params)
    if work_item.save
        render json:{
            message: "work_item created sucessfully",
            work_item: work_item
        }
    else
        render json:{
            message: "work_item not created",
            errors: work_item.errors.full_messages
        }
    end
end

def update
    work_item = WorkItem.find_by(id: params[:id])
    if work_item && work_item.update(work_item_params)
        render json:{
            message: "work_item updated sucessfully",
            work_item: work_item
        }
    else
        render json:{
            message: "work_item not updated",
            errors: work_item.errors.full_messages
        }
    end
end

def destroy
work_item = WorkItem.find_by(id: params[:id])
if work_item && work_item.destroy
    render json:{
        message: "work_item deleted sucessfully",
        work_item: work_item
    }
else
    render json:{
        message: "work_item not deleted",
        errors: work_item.errors.full_messages
    }
end
end

private
def work_item_params
    params.require(:work_item).permit(:title, :status, :project_id)
end


end
