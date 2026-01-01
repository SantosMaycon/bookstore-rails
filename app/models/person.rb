class Person < ApplicationRecord
  validates :name, presence: true, length: { maximum: 50 }
  validates_with PersonValidator
  validates :email, allow_blank: true, allow_nil: true, uniqueness: true, email: true
  validates :born_at, presence: true
  validate :age_limit

  private

  def age_limit
    if self.born_at.nil? || Date.current - self.born_at < 16.years
      errors.add(:born_at, I18n.t('activerecord.errors.messages.older_than_16', default: 'must be at least 16 years ago'))
      throw(:abort)
    end
  end
end
