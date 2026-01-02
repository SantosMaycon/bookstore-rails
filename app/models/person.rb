class Person < ApplicationRecord
  before_save :downcase_email

  validates :name, presence: true, length: { maximum: 50 }
  validates_with PersonValidator
  validates :email, allow_blank: true, allow_nil: true, uniqueness: true, email: true
  validates :born_at, presence: true
  validate :age_limit

  private

  def age_limit
    return if self.born_at.nil?
    age = ((Date.current - self.born_at) / 365.25).to_i
    if age < 16
      errors.add(:born_at, I18n.t('activerecord.errors.messages.older_than_16', default: 'must be at least 16 years ago'))
    end
  end

  def downcase_email
    self.email = self.email.downcase unless self.email.nil?
  end
end
