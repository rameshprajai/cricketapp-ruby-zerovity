module Admin
  class TeamsController < BaseController
    before_action :set_record, only: %i[edit update destroy]

    def index
      @records = Team.order(created_at: :desc)
    end

    def new
      @record = Team.new
    end

    def create
      @record = Team.new(record_params)
      save_and_respond(:new)
    end

    def edit; end

    def update
      @record.assign_attributes(record_params)
      save_and_respond(:edit)
    end

    def destroy
      if @record.destroy
        redirect_to admin_teams_path, notice: "Deleted.", status: :see_other
      else
        redirect_to admin_teams_path, alert: @record.errors.full_messages.to_sentence, status: :see_other
      end
    end

    private

    def set_record
      @record = Team.find(params[:id])
    end

    def record_params
      params.require(:team).permit(:name, :description)
    end

    def save_and_respond(template)
      if @record.save
        redirect_to admin_teams_path, notice: "Saved."
      else
        render template, status: :unprocessable_entity
      end
    end
  end
end
