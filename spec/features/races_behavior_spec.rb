require 'rails_helper'

describe 'interaction for RacesController' do
  include HotGlue::ControllerHelper
  include ActionView::RecordIdentifier

  # HOTGLUE-SAVESTART
  # HOTGLUE-END
  

  let!(:race1) {
    race = create(:race , 
                          name: FFaker::Movie.title )

    race.save!
    race
  }
  
  describe "index" do
    it "should show me the list" do
      visit races_path
      expect(page).to have_content(race1.name)
    end
  end

  describe "new & create" do
    it "should create a new Race" do
      visit races_path
      click_link "New Race"
      expect(page).to have_selector(:xpath, './/h3[contains(., "New Race")]')
      new_name = FFaker::Movie.title 
      find("[name='race[name]']").fill_in(with: new_name)
      click_button "Save"
      expect(page).to have_content("Successfully created")

      expect(page).to have_content(new_name)
    end
  end


  describe "edit & update" do
    it "should return an editable form" do
      visit races_path
      find("a.edit-race-button[href='/races/#{race1.id}/edit']").click

      expect(page).to have_content("Editing #{race1.name.squish || "(no name)"}")
      new_name = FFaker::Movie.title 
      find("[name='race[name]']").fill_in(with: new_name)
      click_button "Save"
      within("turbo-frame#__#{dom_id(race1)} ") do
        expect(page).to have_content(new_name)
      end
    end
  end 

  describe "destroy" do
    it "should destroy" do
      visit races_path
      accept_alert do
        find("form[action='/races/#{race1.id}'] > input.delete-race-button").click
      end
      expect(page).to_not have_content(race1.name)
      expect(Race.where(id: race1.id).count).to eq(0)
    end
  end
end

