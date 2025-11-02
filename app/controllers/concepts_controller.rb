class ConceptsController < ApplicationController
  def index
    @concepts = Concept.all
  end

  def show
    @concept = Concept.find(params[:id])
  end

  def new
    @concept = Concept.new
  end

  def create
    @concept = Concept.new(concept_params)

    if @concept.save
      redirect_to concept_path(@concept)
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def concept_params
    params.expect(concept: [ :name ])
  end
end
