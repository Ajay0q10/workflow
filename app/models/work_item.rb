class WorkItem < ApplicationRecord
  belongs_to :project

  before_save :capitale_title
  after_create :note
  before_validation :set_default_status_pending

  validates :title, presence: true, on: :create
  validates :status, inclusion: { in: ['pending', 'in_progress', 'done'] }
  validate :tittle_should_not_have_test,on: :create 

    scope :pending, -> { where(status: "pending") }
scope :by_project, ->(project_id) { where(project_id: project_id) }


  private

  def note
    puts "new work item #{title} added to project #{project.title}"
  end

  def capitale_title
    self.title = title.capitalize if title.present?
  end


def set_default_status_pending
  self.status ||= "pending" if status.blank?
end


  def tittle_should_not_have_test
    if title.present? && title.downcase.include?('test')
      errors.add(:title, "should not contain word test")
    end
  end

end
