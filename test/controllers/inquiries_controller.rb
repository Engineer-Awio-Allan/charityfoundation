class InquiriesController < ApplicationController
  def new
    @inquiry = Inquiry.new
  end

  def create
    @inquiry = Inquiry.new(inquiry_params)
    if @inquiry.save
      InquiryMailer.send_inquiry(@inquiry).deliver_now
      redirect_to new_inquiry_path, notice: 'Your inquiry has been submitted successfully.'
    else
      render :new
    end
  end

  private

  def inquiry_params
    params.require(:inquiry).permit(:orgName, :contactName, :contactEmail, :interest, :partnerMessage)
  end
end