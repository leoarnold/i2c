class FakeFile
  def initialize(path, _mode = nil)
    raise ArgumentError if path.to_s.empty?

    @path = path
  end

  def sysread(*args)
    method_missing(__method__, *args)
  end

  def syswrite(*args)
    method_missing(__method__, *args)
  end

  private

  def method_missing(symbol, *args)
    puts "#{@path}: #{symbol}(#{args.map(&:inspect).join(', ')})"

    ""
  end

  def respond_to_method_missing?(symbol, _include_private = false)
    true
  end
end