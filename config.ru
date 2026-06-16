# config.ru

ENV['BUNDLE_GEMFILE'] ||= File.expand_path('Gemfile', __dir__)
require 'bundler/setup'
require_relative 'config/environment'
run Rails.application

