# Imagem base com Ruby 2.5.9
FROM ruby:2.5.9

# Resolve o problema de repositórios antigos do Debian (Buster)
RUN echo "deb http://archive.debian.org/debian/ buster main" > /etc/apt/sources.list

# Instala dependências essenciais:
# build-essential: para compilar gems nativas
# libpq-dev: para a gem do PostgreSQL
# nodejs: para o asset pipeline do Rails (JavaScript runtime)
RUN apt-get update -qq && apt-get install -y --no-install-recommends \
    build-essential \
    libpq-dev \
    nodejs

# Define o diretório de trabalho interno do container
WORKDIR /myapp

# Copia e instala as gems do projeto
COPY Gemfile Gemfile.lock ./
RUN gem install bundler:2.2.17
RUN bundle install

# Copia todo o código da aplicação para dentro da imagem
COPY . .

# Expõe a porta que o servidor Rails irá usar
EXPOSE 3000

# Comando padrão para iniciar o servidor
CMD ["rails", "server", "-b", "0.0.0.0"]