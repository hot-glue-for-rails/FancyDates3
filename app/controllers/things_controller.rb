# frozen_string_literal: true

class ThingsController < ApplicationController
  # regenerate this controller with
  # bin/rails generate hot_glue:scaffold Thing 

  helper :hot_glue
  include HotGlue::ControllerHelper

  before_action :authenticate_user!
  before_action :load_thing, only: %i[show edit update destroy]
  after_action -> { flash.discard }, if: -> { request.format.symbol == :turbo_stream }
  
  def load_thing
    @thing = current_user.things.find(params[:id])
  end
  
  
  
  def load_all_things
      @things = current_user.things.page(params[:page])

  end

  def index
    load_all_things
    
  end

  def new
    @thing = Thing.new(user: current_user)
    

    
    @action = 'new' 
  end

  def create
    flash[:notice] = +''
    modified_params = modify_date_inputs_on_params(thing_params.dup, current_user, {:bbb=>:time, :ccc=>:datetime})
    modified_params = modified_params.merge(user: current_user) 

    
    @thing = Thing.new(modified_params)

      
      
    
    if @thing.save
      flash[:notice] = "Successfully created #{@thing.to_label}"
      
      load_all_things
      render :create
    else
      flash[:alert] = "Oops, your Thing could not be created. #{@hawk_alarm}"
      @action = 'new'
      render :create, status: :unprocessable_entity
    end
  end



  def show
    redirect_to edit_thing_path(@thing)
  end

  def edit
    @action = 'edit'
    render :edit
  end

  def update
    flash[:notice] = +''
    flash[:alert] = nil
    

    modified_params = modify_date_inputs_on_params(update_thing_params.dup, current_user, {:bbb=>:time, :ccc=>:datetime})
    modified_params = modified_params.merge(user: current_user) 
    
      
      
   
    
    @thing.assign_attributes(modified_params)
      
      
    if @thing.save
      
      
      
      flash[:notice] << "Saved #{@thing.to_label}"
      flash[:alert] = @hawk_alarm if @hawk_alarm
      render :update, status: :unprocessable_entity
    else
      flash[:alert] = "Thing could not be saved. #{@hawk_alarm}"
      
      @action = 'edit'
      render :update, status: :unprocessable_entity
    end
  end

  def destroy
    
    begin
      @thing.destroy!
      flash[:notice] = 'Thing successfully deleted'
    rescue ActiveRecord::RecordNotDestroyed => e
      flash[:alert] = 'Thing could not be deleted'
    end
    
    load_all_things
  end



  def thing_params
    fields = :aaa, :bbb, :ccc
    params.require(:thing).permit(fields)
  end

  
  def update_thing_params
    fields = :aaa, :bbb, :ccc
    
    params.require(:thing).permit(fields)
  end
  

  
  def namespace
    
  end
end


