module Admin
  class FixturesController < BaseController
    before_action :set_record, only: %i[edit update destroy]

    def index
      @records = Fixture.order(created_at: :desc)
    end

    def new
      @record = Fixture.new
    end

    def create
      @record = Fixture.new(record_params)
      save_and_respond(:new)
    end

    def edit; end

    def update
      @record.assign_attributes(record_params)
      save_and_respond(:edit)
    end

    def destroy
      if @record.destroy
        redirect_to admin_fixtures_path, notice: "Deleted.", status: :see_other
      else
        redirect_to admin_fixtures_path, alert: @record.errors.full_messages.to_sentence, status: :see_other
      end
    end

    private

    def set_record
      @record = Fixture.find(params[:id])
    end

    def record_params
      params.require(:fixture).permit(:team_id, :opponent, :venue, :starts_at, :home, :result, :our_score, :their_score)
    end

    def save_and_respond(template)
      if @record.save
        redirect_to admin_fixtures_path, notice: "Saved."
      else
        render template, status: :unprocessable_entity
      end
    end
  end
end
