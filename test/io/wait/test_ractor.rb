# frozen_string_literal: true
require 'test/unit'
require 'rbconfig'

class TestIOWaitInRactor < Test::Unit::TestCase
  ext = "/io/wait.#{RbConfig::CONFIG['DLEXT']}"
  EXT_PATH = $".find {|path| path.end_with?(ext)}.freeze

  def test_ractor
    assert_in_out_err(%W[-r#{EXT_PATH}], <<-"end;", ["true"], [])
      class Ractor
        alias value take
      end unless Ractor.method_defined? :value # compat with Ruby 3.4 and olders

      $VERBOSE = nil
      r = Ractor.new do
        $stdout.equal?($stdout.wait_writable)
      end
      puts r.value
    end;
  end
end if defined? Ractor
