FROM ruby:V_RUBY-alpine3.25

WORKDIR /usr/src
COPY --chown=0:0 Gemfile Gemfile

RUN apk add --no-cache build-base=0.5-r4 && \
    gem update --system V_GEMS && \
    gem install bundler --version V_BUNDLER && \
    bundle install

EXPOSE 4000
EXPOSE 35729
VOLUME "/usr/src"

ENTRYPOINT ["bundle", "exec", "jekyll", "serve", "--host", "0.0.0.0", "--disable-disk-cache", "--future", "--livereload", "--safe", "--trace"]
