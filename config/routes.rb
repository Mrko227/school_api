Rails.application.routes.draw do
  resources :students, only: [:create, :destroy]
  resources :schools do
    resources :classes do
      get 'students', to: 'students#getClassStudentList'
    end
  end
end
