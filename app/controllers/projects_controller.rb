class ProjectsController < ApplicationController

def index 
    projects =Project.all
    render json: projects
end

def show
    project = Project.find(params[:id])
    render json: project
end

def create
    project = Project.new(project_params)
    if project.save
        render json:{
            message: "project created sucessfully",
            project: project
        }
    else
        render json:{
            message: "project not created",
            errors: project.errors.full_messages
        }
    end
end

def update
    project = Project.find_by(id: params[:id])
    if project && project.update(project_params)
        render json:{
            message: "project updated sucessfully",
            project: project
        }
    else
        render json:{
            message: "project not updated",
            errors: project.errors.full_messages
        }
    end
end

def destroy
project = Project.find_by(id: params[:id])
if project && project.destroy
    render json:{
        message: "project deleted sucessfully",
        project: project
    }
else
    render json:{
        message: "project not deleted",
        errors: project.errors.full_messages
    }
end
end

private
def project_params
    params.require(:project).permit(:title, :description, :employee_id)
end


end
