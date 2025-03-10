class StudentsController < ApplicationController
  # POST /students - создание нового студента
  def create
    student = Student.new(student_params)
    if student.save
      render json: student, status: :created, headers: { 'X-Auth-Token' => generate_token(student.id) }
    else
      render json: { error: student.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # DELETE /students/{user_id} - удаление студента
  def destroy
    student = Student.find_by(id: params[:user_id])
    if student
      student.destroy
      head :no_content
    else
      render json: { error: 'Некорректный id студента' }, status: :bad_request
    end
  end

  private

  # Метод для параметров студента
  def student_params
    params.require(:student).permit(:first_name, :last_name, :surname, :class_id, :school_id)
  end

  # Метод для генерации токена
  def generate_token(user_id)
    # Логика генерации токена (например, используя JWT или другую библиотеку)
    # Это упрощенный пример, реальная реализация будет зависеть от ваших требований
    Digest::SHA256.hexdigest("#{user_id}#{Rails.application.credentials.secret_key_base}")
  end
end

