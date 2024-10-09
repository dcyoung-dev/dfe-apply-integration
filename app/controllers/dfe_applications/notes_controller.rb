class DfEApplications::NotesController < ApplicationController
  def index
    provider = Provider.find(params[:provider_id])
    dfe_application = provider.dfe_applications.find(params[:dfe_application_id])
    dfe_notes = dfe_application.to_resource.notes.map do |note|
      DfENote.new(note.to_h)
    end

    render locals: {
      provider: provider,
      dfe_application: dfe_application,
      dfe_notes: dfe_notes
    }
  end

  def new
    provider = Provider.find(params[:provider_id])
    dfe_application = provider.dfe_applications.find(params[:dfe_application_id])

    dfe_note = DfENote.new

    render locals: {
      provider:,
      dfe_application:,
      dfe_note:
    }
  end

  def create
    provider = Provider.find(params[:provider_id])
    dfe_application = provider.dfe_applications.find(params[:dfe_application_id])

    dfe_note = DfENote.new(dfe_note_params)

    if dfe_note.save
      client = DfE::Client.for_provider(provider:)
      api_application = client.notes.create(
        dfe_application_id: dfe_application.to_resource.id,

        attribution_full_name: "Vendor Integration",
        attribution_email: "vendor@integrations.test",
        attribution_user_id: "system",
        meta_timestamp: Time.zone.now.iso8601,

        **dfe_note.to_api_create_params)
      dfe_application.update_from_api(api_application)

      redirect_to provider_dfe_application_notes_path(provider, dfe_application)
    else
      render :new, locals: {
        provider: provider,
        dfe_application: dfe_application,
        dfe_note: dfe_note
      }, status: :unprocessable_entity
    end
  end

  private

  def dfe_note_params
    params.require(:dfe_note).permit(:message)
  end
end
