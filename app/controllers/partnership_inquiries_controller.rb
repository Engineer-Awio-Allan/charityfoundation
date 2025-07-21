class PartnershipInquiriesController < ApplicationController
  before_action :set_partnership_inquiry, only: %i[ show edit update destroy ]

  def index
    @partnership_inquiries = PartnershipInquiry.all
  end

  def show
  end

  def new
    @partnership_inquiry = PartnershipInquiry.new
  end

  def edit
  end

  def create
    @partnership_inquiry = PartnershipInquiry.new(partnership_inquiry_params)

    respond_to do |format|
      if @partnership_inquiry.save
        format.html { redirect_to page_parteners_path(@partnership_inquiry), notice: "Partnership inquiry was successfully created." }
        format.json { render :show, status: :created, location: @partnership_inquiry }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @partnership_inquiry.errors, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @partnership_inquiry.update(partnership_inquiry_params)
        format.html { redirect_to partnership_inquiry_path(@partnership_inquiry), notice: "Partnership inquiry was successfully updated." }
        format.json { render :show, status: :ok, location: @partnership_inquiry }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @partnership_inquiry.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @partnership_inquiry.destroy!
    respond_to do |format|
      format.html { redirect_to partnership_inquiries_url, notice: "Partnership inquiry was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    def set_partnership_inquiry
      @partnership_inquiry = PartnershipInquiry.find(params[:id])
    end

    def partnership_inquiry_params
      params.require(:partnership_inquiry).permit(:organization_name, :contact_name, :contact_email, :interest, :message)
    end
end