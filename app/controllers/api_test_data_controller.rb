class APITestDataController < ApplicationController
  def show
    render locals: { provider: }
  end

  def new
    test_data_form = TestDataForm.new
    render locals: { provider: provider, test_data_form: test_data_form }
  end

  def create
    test_data_form = TestDataForm.new(test_data_form_params)

    if test_data_form.valid?
      client = DfE::Client.for_provider(provider:)
      client.test_data.create(**test_data_form.to_payload)

      redirect_to provider_api_test_data_path(provider)
    else
      render :new, locals: { provider: provider, test_data_form: test_data_form }
    end
  end

  def destroy
    client = DfE::Client.for_provider(provider:)
    client.test_data.destroy

    redirect_to provider_api_test_data_path(provider)
  end

  private

  def provider
    @provider ||= Provider.find(params[:provider_id])
  end

  def test_data_form_params
    params.require(:test_data_form).permit(
      :count,
      :courses_per_application,
      :for_training_courses,
      :for_ratified_courses,
      :for_test_provider_courses,
      :previous_cycle,
      :next_cycle,
      :incomplete_references
    )
  end
end

class TestDataForm
  include ActiveModel::Model
  include ActiveModel::Attributes

  attribute :count, :integer, default: 100
  attribute :courses_per_application, :integer, default: 1
  attribute :for_training_courses, :boolean, default: false
  attribute :for_ratified_courses, :boolean, default: false
  attribute :for_test_provider_courses, :boolean, default: false
  attribute :previous_cycle, :boolean, default: false
  attribute :next_cycle, :boolean, default: false
  attribute :incomplete_references, :boolean, default: false

  validates :count, presence: true, numericality: { only_integer: true, greater_than: 0, less_than_or_equal_to: 100 }
  validates :courses_per_application, presence: true, numericality: { only_integer: true, greater_than: 0, less_than_or_equal_to: 3 }

  def to_payload
    {
      count: count,
      courses_per_application: courses_per_application,
      for_training_courses: for_training_courses,
      for_ratified_courses: for_ratified_courses,
      for_test_provider_courses: for_test_provider_courses,
      previous_cycle: previous_cycle,
      next_cycle: next_cycle,
      incomplete_references: incomplete_references
    }
  end
end
