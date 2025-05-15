# frozen_string_literal: true

class RacePeopleController < ApplicationController
  # regenerate this controller with
  # bin/rails generate hot_glue:scaffold RacePerson --alt-lookups='person_id{email}' --gd

  helper :hot_glue
  include HotGlue::ControllerHelper

  
  before_action :load_race_person, only: %i[show edit update destroy]
  after_action -> { flash.discard }, if: -> { request.format.symbol == :turbo_stream }
  
  def load_race_person
    @race_person = RacePerson.find(params[:id])
  end
  
  
  
  def load_all_race_people
      @race_people = RacePerson.page(params[:page])

  end

  def index
    load_all_race_people
    
  end

  def new
    @race_person = RacePerson.new
    
  end

  def create
    flash[:notice] = +''
    modified_params = modify_date_inputs_on_params(race_person_params.dup, nil, [])

   
    
    @race_person = RacePerson.new(modified_params)
    
      
    
    if @race_person.save
      flash[:notice] = "Successfully created #{@race_person.to_label}"
      
      load_all_race_people
      render :create
    else
      flash[:alert] = "Oops, your race_person could not be created. #{@hawk_alarm}"
      @action = 'new'
      render :create, status: :unprocessable_entity
    end
  end



  def show
    redirect_to edit_race_person_path(@race_person)
  end

  def edit
    @action = 'edit'
    render :edit
  end

  def update
    flash[:notice] = +''
    flash[:alert] = nil
    

    modified_params = modify_date_inputs_on_params(update_race_person_params.dup, nil, [])
    

    

      
      
    
    
      
      
    if @race_person.update(modified_params)
      
      
      
      flash[:notice] << "Saved #{@race_person.to_label}"
      flash[:alert] = @hawk_alarm if @hawk_alarm
      render :update, status: :unprocessable_entity
    else
      flash[:alert] = "Race Person could not be saved. #{@hawk_alarm}"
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
    
    load_all_race_people
  end



  def race_person_params
    params.require(:race_person).permit()
  end

  
  def update_race_person_params
    params.require(:race_person).permit()
  end
  

  
  def namespace
    
  end
end


