require 'rails_helper'

describe 'interaction for ThingsController' do
  include HotGlue::ControllerHelper
  include ActionView::RecordIdentifier

  # HOTGLUE-SAVESTART
  # HOTGLUE-END
  let(:current_user) {create(:user)}



  let!(:thing1) {
    thing = create(:thing, user: current_user , 
                          aaa: Date.current + rand(50).days, 
                          bbb: Time.current + rand(5000).seconds, 
                          ccc: DateTime.current + 1.day )

    thing.save!
    thing
  }
 
  before do
    login_as(current_user)
  end  
  let(:testing_timezone) {
    Rails.application.config.time_zone
  }
  describe "index" do
    it "should show me the list" do
      visit things_path
      expect(page).to have_content(thing1.aaa)
      
      expect(page).to have_content(thing1.ccc.in_time_zone(testing_timezone).strftime('%m/%d/%Y @ %l:%M %p %Z').gsub('  ', ' '))
    end
  end

  describe "new & create" do
    it "should create a new Thing" do
      visit things_path
      click_link "New Thing"
      expect(page).to have_selector(:xpath, './/h3[contains(., "New Thing")]')
      new_aaa = Date.current + (rand(100).days) 
      find("[name='thing[aaa]']").fill_in(with: new_aaa)
      new_bbb = Time.current + 5.seconds 
      find("[name='thing[bbb]']").fill_in(with: new_bbb)
      new_ccc = DateTime.current + 1.year 
      find("[name='thing[ccc]']").fill_in(with: new_ccc)
      click_button "Save"
      expect(page).to have_content("Successfully created")

      expect(page).to have_content(new_aaa)
      expect(page).to have_content(new_bbb.strftime('%l:%M %p').strip)
      expect(page).to have_content(new_ccc.in_time_zone(testing_timezone).strftime('%m/%d/%Y @ %l:%M %p %Z').gsub('  ', ' '))
    end
  end


  describe "edit & update" do
    it "should return an editable form" do
      visit things_path
      find("a.edit-thing-button[href='/things/#{thing1.id}/edit']").click

      expect(page).to have_content("Editing #{thing1.to_label.squish || "(no name)"}")
      new_aaa = Date.current + (rand(100).days) 
      find("[name='thing[aaa]']").fill_in(with: new_aaa)
      new_bbb = Time.current + 5.seconds 
      find("[name='thing[bbb]']").fill_in(with: new_bbb)
      new_ccc = DateTime.current + 1.year 
      find("[name='thing[ccc]']").fill_in(with: new_ccc)
      click_button "Save"
      within("turbo-frame#__#{dom_id(thing1)} ") do
        expect(page).to have_content(new_aaa)
       expect(page).to have_content(new_bbb.strftime('%l:%M %p').strip)
       expect(page).to have_content(new_ccc.in_time_zone(testing_timezone).strftime('%m/%d/%Y @ %l:%M %p %Z').gsub('  ', ' '))
      end
    end
  end 

  describe "destroy" do
    it "should destroy" do
      visit things_path
      accept_alert do
        find("form[action='/things/#{thing1.id}'] > input.delete-thing-button").click
      end
      expect(page).to_not have_content(thing1.to_label)
      expect(Thing.where(id: thing1.id).count).to eq(0)
    end
  end
end

