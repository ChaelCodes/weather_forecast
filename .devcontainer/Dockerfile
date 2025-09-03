# Make sure RUBY_VERSION matches the Ruby version in .ruby-version
ARG RUBY_VERSION=3.3.9
FROM ruby:$RUBY_VERSION

COPY Gemfile Gemfile.lock .

RUN bundle install
