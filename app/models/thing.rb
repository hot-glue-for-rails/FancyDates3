class Thing < ApplicationRecord
  belongs_to :user



  def to_label
    aaa.to_s + bbb.to_s + ccc.to_s
  end
end
