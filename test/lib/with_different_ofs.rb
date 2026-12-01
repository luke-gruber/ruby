# frozen_string_literal: true
module DifferentOFS
  module WithDifferentOFS
    def setup
      super
      if defined?(Ractor.main) && Ractor.current != Ractor.main
        omit "$, is not accessible from non-main Ractor"
      end
      verbose, $VERBOSE = $VERBOSE, nil
      @ofs, $, = $,, "-"
      $VERBOSE = verbose
    end
    def teardown
      return super unless defined?(@ofs)
      verbose, $VERBOSE = $VERBOSE, nil
      $, = @ofs
      $VERBOSE = verbose
      super
    end
  end

  def self.extended(klass)
    super(klass)
    klass.const_set(:DifferentOFS, Class.new(klass).class_eval {include WithDifferentOFS}).name
  end
end
