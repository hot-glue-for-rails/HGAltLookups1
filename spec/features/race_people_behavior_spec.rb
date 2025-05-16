require 'rails_helper'

describe 'interaction for RacePeopleController' do
  include HotGlue::ControllerHelper
  include ActionView::RecordIdentifier

  # HOTGLUE-SAVESTART
  # HOTGLUE-END
  
  let!(:person1) {create(:person)}
  let!(:race_person1) {
    race_person = create(:race_person, race: race , 
                          person: person1 )

    race_person.save!
    race_person
  }
  let(:race) {create(:race , : current_user )}
  
  describe "index" do
    it "should show me the list" do
      visit race_race_people_path(race)
      
    end
  end

  describe "new & create" do
    it "should create a new Race Person" do
      visit race_race_people_path(race)
      click_link "New Race Person"
      expect(page).to have_selector(:xpath, './/h3[contains(., "New Race Person")]')
      person_id_selector = find("[name='race_person[person_id]']").click 
      person_id_selector.first('option', text: person1.name).select_option
      click_button "Save"
      expect(page).to have_content("Successfully created")

       expect(page).to have_content(person1.name)
    end
  end


  describe "edit & update" do
    it "should return an editable form" do
      visit race_race_people_path(race)
      find("a.edit-race_person-button[href='/race_people/#{race_person1.id}/edit']").click

      expect(page).to have_content("Editing #{race_person1.to_label.squish || "(no name)"}")
      person_id_selector = find("[name='race_person[person_id]']").click 
      person_id_selector.first('option', text: person1.name).select_option
      click_button "Save"
      within("turbo-frame#__#{dom_id(race_person1)} ") do
         expect(page).to have_content(person1.name)
      end
    end
  end 

  describe "destroy" do
    it "should destroy" do
      visit race_race_people_path(race)
      accept_alert do
        find("form[action='/races/#{race.id}/race_people/#{race_person1.id}'] > input.delete-race_person-button").click
      end
      expect(page).to_not have_content(race_person1.to_label)
      expect(RacePerson.where(id: race_person1.id).count).to eq(0)
    end
  end
end

