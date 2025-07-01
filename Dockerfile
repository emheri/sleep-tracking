# syntax=docker/dockerfile:1

ARG RUBY_VERSION
FROM ruby:$RUBY_VERSION-slim

WORKDIR /app

# Install required OS packages
RUN apt-get update -qq && apt-get install --no-install-recommends -y \
    build-essential \
    curl \
    git \
    libpq-dev \
    postgresql-client \
    libffi-dev \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# Configure bundler
ENV BUNDLE_JOBS=4 \
    BUNDLE_RETRY=3

# Install gems
COPY Gemfile Gemfile.lock ./
RUN bundle install

# Copy the full app source
COPY . .

# Default command for container startup (manual app start)
CMD bash -c "(bundle check || bundle) && bash -c 'echo Container initialized' && tail -f /dev/null"
