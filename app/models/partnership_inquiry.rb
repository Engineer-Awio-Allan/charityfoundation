class PartnershipInquiry < ApplicationRecord
  def self.to_csv
  attributes = %w[id organization_name contact_name contact_email interest message created_at]
  
  CSV.generate(headers: true) do |csv|
    csv << attributes
    
    all.each do |inquiry|
      csv << attributes.map { |attr| inquiry.send(attr) }
    end
  end
end
end
