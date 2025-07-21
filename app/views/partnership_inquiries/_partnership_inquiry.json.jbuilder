json.extract! partnership_inquiry, :id, :organization_name, :contact_name, :contact_email, :interest, :message, :created_at, :updated_at
json.url partnership_inquiry_url(partnership_inquiry, format: :json)
