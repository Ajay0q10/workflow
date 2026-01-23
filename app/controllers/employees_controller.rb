class EmployeesController < ApplicationController

before_action :set_employe, only:[:show, :update, :destroy] 
skip_before_action :authorize_request,only: [:login]


def Login
    # code of login
end


def index 
    employees =Employee.all
    render json: employees
end

def show
    employee = Employee.find(params[:id])
    render json: employee
end

def create
    employee = Employee.new(employee_params)
    if employee.save
        render json:{
            message: "employee created sucessfully",
            employee: employee
        }
    else
        render json:{
            message: "employee not created",
            errors: employee.errors.full_messages
        }
    end
end

def update 
    employee = Employee.find_by(id: params[:id])
    if employee && employee.update(employee_params)
        render json:{
            message: "employee updated sucessfully",
            employee: employee
        }
    else
        render json:{
            message: "employee not updated",
            errors: employee.errors.full_messages
        }
    end
end

def destroy
employee = Employee.find_by(id: params[:id])
if employee && employee.destroy
    render json:{
        message: "employee deleted sucessfully",
        employee: employee
    }
else
    render json:{
        message: "employee not deleted",
        errors: employee.errors.full_messages
    }
end
end




private

def set_employe
    employee = Employee.find_by(id: params[:id])
        render json:{
            error: "Employee not found"
        }
    end
end



def employee_params
    params.require(:employee).permit(:name, :email, :role)
end

end
