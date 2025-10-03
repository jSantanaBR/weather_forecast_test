class ApplicationController < ActionController::Base

  def normalize(zipcode)
    #Normalize zip to remove any non numeric character from string
    zipcode.to_s.gsub(/\D/, "")
  end

end
