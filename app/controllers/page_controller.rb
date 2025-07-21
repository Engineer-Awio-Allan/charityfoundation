class PageController < ApplicationController
  def  index
     @featured_stories = [
      {
        title: "Sarah's Journey",
        description: "From homelessness to owning a small business through our microloan program.",
        image: "story1.jpg"
      },
      {
        title: "James' Education",
        description: "Now in school after receiving shelter and support from our foundation.",
        image: "story2.jpg"
      },
      {
        title: "Women's Tech Group",
        description: "Digital skills training helped 50 women start online businesses.",
        image: "story3.jpg"
      }
    ]
  end

  def about
  end

  def women
  end

  def children
  end

  def getinvolve
  end

  def donate
  end

  def stories
  end

  def parteners
      @partnership_inquiry = PartnershipInquiry.new
  end

  def partners
  @partnership_inquiry = PartnershipInquiry.new
end

  def blogs
  end

  def contact
  end

  def services
  end
end
