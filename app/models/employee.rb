class Employee < ApplicationRecord
    has_many :projects , dependent: :destroy

    before_save :capitaliize_namw
    before_save :downcase_email
    before_create :set_default_role
    after_destroy :delete_emp

    validates :name, presence: true, length: { minimum: 2 }
    validates :email, presence: true, uniqueness: true
    validates :role, presence: true, inclusion: { in: ["developer", "manager", "tester", "admin"] }

    private

    def delete_emp
        puts "employee #{name} has been deleted"
    end

    def set_default_role
        self.role ||= "developer"
    end

    def downcase_email
        self.email = email.downcase if email.present?
    end


    def capitaliize_namw
        self.name = name.capitalize if name.present?
    end 



end
