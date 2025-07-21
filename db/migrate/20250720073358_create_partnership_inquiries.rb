class CreatePartnershipInquiries < ActiveRecord::Migration[8.0]
  def change
    create_table :partnership_inquiries do |t|
      t.string :organization_name
      t.string :contact_name
      t.string :contact_email
      t.string :interest
      t.text :message

      t.timestamps
    end
  end
end
