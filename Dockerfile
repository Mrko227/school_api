# Используем официальный образ Ruby
FROM ruby:3.1

# Установите необходимые зависимости
RUN apt-get update -qq && apt-get install -y nodejs postgresql-client

# Установите рабочую директорию
ENV RAILS_ROOT /school_api
RUN mkdir -p $RAILS_ROOT
WORKDIR $RAILS_ROOT

# Копируйте Gemfile и Gemfile.lock и установите гемы
COPY Gemfile Gemfile.lock ./
RUN bundle install

# Копируйте все файлы
COPY . .

# Обеспечьте то, чтобы сервер Rails запускался при запуске контейнера
CMD ["rails", "server", "-b", "0.0.0.0"]