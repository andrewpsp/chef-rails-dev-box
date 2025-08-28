# Dockerfile for Ruby on Rails (latest) with ChefDK compatibility
FROM ruby:3.3-slim

# Install system dependencies
RUN apt-get update -qq && \
    apt-get install -y build-essential libpq-dev nodejs curl git

# Install ChefDK (latest)
RUN curl -L https://omnitruck.chef.io/install.sh | bash -s -- -P chefdk

# Set up working directory
WORKDIR /app

# Install Rails (latest)
RUN gem install rails

# Copy Gemfile and install dependencies if present
COPY Gemfile Gemfile.lock ./
RUN bundle install || true

# Expose default Rails port
EXPOSE 3000

CMD ["rails", "server", "-b", "0.0.0.0"]
