class InquiryMailer < ApplicationMailer
  default from: 'no-reply@yourdomain.com'

  def send_inquiry(inquiry)
    @inquiry = inquiry
    mail(to: 'allanawio20@gmail.com', subject: 'New Partnership Inquiry')
  end
end