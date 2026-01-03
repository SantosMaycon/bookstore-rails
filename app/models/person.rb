class Person < ApplicationRecord
  before_save :downcase_email

  validates :name, presence: true, length: { maximum: 50 }
  validates_with PersonValidator
  validates :email, allow_blank: true, allow_nil: true, uniqueness: true, email: true
  validates :born_at, presence: true
  validate :age_limit

  has_secure_password
  has_secure_token :password_reset_token

  validates :password, presence: { on: :create }, length: { minimum: 8, allow_blank: true }

  scope :admins, -> { where(admin: true) }
  scope :by_domain, ->(domain) { where("email LIKE ?", "%@#{domain}") }
  default_scope -> { order(:name) }

  def self.auth(email, password)
    person = Person.find_by(email: email.downcase)
    person && person.authenticate(password) ? person : nil
  end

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
