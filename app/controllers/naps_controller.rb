class NapsController < ApplicationController
    def index
    end

    def new
        @nap = Nap.new
    end

    def show
        @nap = Nap.find_by(id: params[:id])
    end

    def create
        nap = Nap.new(nap_params)
        if nap.save
            flash[:notice] = "診断が完了しました"
            redirect_to nap_path(nap.id)
        else
            redirect_to :action => "new"
        end
    end
  
  private
    def nap_params
        params.require(:nap).permit(:question1, :question2, :question3, :question4)
    end
end
