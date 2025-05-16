# frozen_string_literal: true

class RacePeopleController < ApplicationController
  # regenerate this controller with
  # bin/rails generate hot_glue:scaffold RacePerson --alt-foreign-key-lookup='person_id{email}' --smart-layout --nested='race' --gd

  helper :hot_glue
  include HotGlue::ControllerHelper

  
     
  before_action :race
  before_action :load_race_person, only: %i[show edit update destroy]
  after_action -> { flash.discard }, if: -> { request.format.symbol == :turbo_stream }
    def race
    @race ||= Race.find(params[:race_id]) 
  end
  
    
  
  def load_race_person
    @race_person = @race.race_people.find(params[:id])
  end
  
  
  
  def load_all_race_people
      @race_people = race.race_people.includes(:person).page(params[:page])

  end

  def index
    load_all_race_people
    
  end

  def new
    @race_person = RacePerson.new(race: @race)
    
  end

  def create
    flash[:notice] = +''
    modified_params = modify_date_inputs_on_params(race_person_params.dup, nil, [])
    modified_params = modified_params.merge(race: @race) 

   
    
    person = Person.find_by(email: race_person_params[:__lookup_person_email] )
    modified_params.tap { |hs| hs.delete(:__lookup_person_email)}
     @race_person = RacePerson.new(modified_params.merge(person: person))
    
      
    
    if @race_person.save
      flash[:notice] = "Successfully created #{@race_person.to_label}"
      race.reload
      load_all_race_people
      render :create
    else
      flash[:alert] = "Oops, your race_person could not be created. #{@hawk_alarm}"
      @action = 'new'
      render :create, status: :unprocessable_entity
    end
  end



  def show
    redirect_to edit_race_race_person_path(race,@race_person)
  end

  def edit
    @action = 'edit'
    render :edit
  end

  def update
    flash[:notice] = +''
    flash[:alert] = nil
    

    modified_params = modify_date_inputs_on_params(update_race_person_params.dup, nil, [])
    modified_params = modified_params.merge(race: @race) 
    
      
    person = Person.find_by(email: race_person_params[:__lookup_person_email] )
    modified_params.tap { |hs| hs.delete(:__lookup_person_email)}

      
      
    modified_params.merge!(person: person)
    
    
    
      
      
    if @race_person.update(modified_params)
      race.reload
      
      
      flash[:notice] << "Saved #{@race_person.to_label}"
      flash[:alert] = @hawk_alarm if @hawk_alarm
      render :update, status: :unprocessable_entity
    else
      flash[:alert] = "Race Person could not be saved. #{@hawk_alarm}"
      @race_person.person_id = RacePerson.find(@race_person.id).person.id if @race_person.errors.include?(:person)
      @action = 'edit'
      render :update, status: :unprocessable_entity
    end
  end

  def destroy
    
    begin
      @race_person.destroy
      flash[:notice] = 'Race Person successfully deleted'
    rescue ActiveRecordError => e
      flash[:alert] = 'Race Person could not be deleted'
    end
    race.reload
    load_all_race_people
  end



  def race_person_params
    params.require(:race_person).permit(:person_id, :__lookup_person_email)
  end

  
  def update_race_person_params
    params.require(:race_person).permit(:person_id, :__lookup_person_email)
  end
  

  
  def namespace
    
  end
end


