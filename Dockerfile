FROM ruby:3.2-slim

RUN apt-get update -qq && \
    apt-get install -y --no-install-recommends \
    build-essential \
    git \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /site

COPY Gemfile* ./

RUN gem install bundler && \
    bundle install 

COPY . .

EXPOSE 4000

CMD ["bundle", "exec", "jekyll", "serve", \
    "--host", "0.0.0.0", \
    "--livereload", \
    "--force_polling"]
