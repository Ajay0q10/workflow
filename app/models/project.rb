class Project < ApplicationRecord
  belongs_to :employee
  has_many :work_items, dependent: :destroy

  before_save :capitalize_title
  before_create :set_description

  validates :title, presence: true
  validates :description, presence: true
  
  private

  def set_description
    self.description ||= "no description provided"
  end
  

  def capitalize_title
    self.title = title.capitalize if title.present?
  end

end
