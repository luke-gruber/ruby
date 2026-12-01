# frozen_string_literal: true

require_relative 'test_helper'

class JSONFixturesTest < Test::Unit::TestCase
  fixtures = File.join(File.dirname(__FILE__), 'fixtures/{fail,pass}*.json')
  passed, failed = Dir[fixtures].map(&:freeze).partition { |f| f['pass'] }

  passed.each do |f|
    name = File.basename(f).gsub(".", "_").freeze
    source = File.read(f).freeze
    define_method("test_#{name}", &JSONTestSupport.shareable_proc(proc do
      assert JSON.parse(source), "Did not pass for fixture '#{File.basename(f)}': #{source.inspect}"
    rescue JSON::ParserError
      raise "#{File.basename(f)} parsing failure"
    end))
  end

  failed.each do |f|
    name = File.basename(f).gsub(".", "_").freeze
    source = File.read(f).freeze
    define_method("test_#{name}", &JSONTestSupport.shareable_proc(proc do
      assert_raise(JSON::ParserError, JSON::NestingError,
        "Did not fail for fixture '#{name}': #{source.inspect}") do
        JSON.parse(source)
      end
    end))
  end
end
