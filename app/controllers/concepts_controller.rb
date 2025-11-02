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

  def edit
    @concept = Concept.find(params[:id])
  end

  def update
    @concept = Concept.find(params[:id])

    if @concept.update(concept_params)
      flash[:notice] = "Concept updated successfully!"
      redirect_to concept_path(@concept)
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @concept = Concept.find(params[:id])

    @concept.destroy
    flash[:notice] = "Concept deleted."
    redirect_to concepts_path
  end

  private

  def concept_params
    params.expect(concept: [ :name ])
  end
end
