.PHONY: install serve build clean

# Установка зависимостей
install:
	bundle install

# Запуск локального сервера
serve:
	bundle exec jekyll serve --livereload

# Сборка сайта
build:
	bundle exec jekyll build

# Очистка временных файлов
clean:
	bundle exec jekyll clean
	rm -rf .jekyll-cache .sass-cache

# Просмотр конфигурации
config:
	bundle exec jekyll doctor
