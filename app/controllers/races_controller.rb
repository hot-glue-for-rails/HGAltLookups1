# frozen_string_literal: true

class RacesController < ApplicationController
  # regenerate this controller with
  # bin/rails generate hot_glue:scaffold Race --gd --downnest='race_people' --smart-layout

  helper :hot_glue
  include HotGlue::ControllerHelper

  
  before_action :load_race, only: %i[show edit update destroy]
  after_action -> { flash.discard }, if: -> { request.format.symbol == :turbo_stream }
  
  def load_race
    @race = Race.find(params[:id])
  end
  
  
  
  def load_all_races
      @races = Race.page(params[:page])

  end

  def index
    load_all_races
    
  end

  def new
    @race = Race.new
    
  end

  def create
    flash[:notice] = +''
    modified_params = modify_date_inputs_on_params(race_params.dup, nil, [])

   
    
    @race = Race.new(modified_params)
    
      
    
    if @race.save
      flash[:notice] = "Successfully created #{@race.name}"
      
      load_all_races
      render :create
    else
      flash[:alert] = "Oops, your race could not be created. #{@hawk_alarm}"
      @action = 'new'
      render :create, status: :unprocessable_entity
    end
  end



  def show
    redirect_to edit_race_path(@race)
  end

  def edit
    @action = 'edit'
    render :edit
  end

  def update
    flash[:notice] = +''
    flash[:alert] = nil
    

    modified_params = modify_date_inputs_on_params(update_race_params.dup, nil, [])
    

    

      
      
    
    
      
      
    if @race.update(modified_params)
      
      
      
      flash[:notice] << "Saved #{@race.name}"
      flash[:alert] = @hawk_alarm if @hawk_alarm
      render :update, status: :unprocessable_entity
    else
      flash[:alert] = "Race could not be saved. #{@hawk_alarm}"
      @action = 'edit'
      render :update, status: :unprocessable_entity
    end
  end

  def destroy
    
    begin
      @race.destroy
      flash[:notice] = 'Race successfully deleted'
    rescue ActiveRecordError => e
      flash[:alert] = 'Race could not be deleted'
    end
    
    load_all_races
  end



  def race_params
    params.require(:race).permit(:name)
  end

  
  def update_race_params
    params.require(:race).permit(:name)
  end
  

  
  def namespace
    
  end
end


