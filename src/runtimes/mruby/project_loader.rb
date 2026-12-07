# Built into the interpreter. Project files are kept in its passive Wasm data.
module Kernel
  private def puts(*values)
    if values.empty?
      print "\n"
      return nil
    end
    active = []
    emit = nil
    emit = ->(value) {
      if value.kind_of?(Array)
        if active.any? { |item| item.equal?(value) }
          print "[...]\n"
        else
          active << value
          value.each { |item| emit.call(item) }
          active.pop
        end
      else
        string = value.to_s
        print string
        print "\n" unless string.end_with?("\n")
      end
    }
    values.each { |value| emit.call(value) }
    nil
  end
end

module WrosRuby
  def self.resolve(feature, caller)
    unless feature.kind_of?(String)
      raise TypeError, "expected a String feature name"
    end
    if feature.empty? || feature.start_with?("/") || feature.include?("\0")
      raise LoadError, "invalid project feature: #{feature.inspect}"
    end
    parts = caller ? caller.split("/")[0...-1] : []
    feature.split("/").each do |part|
      case part
      when "", "." then next
      when ".."
        raise LoadError, "feature outside the project: #{feature}" if parts.empty?
        parts.pop
      else
        parts << part
      end
    end
    path = parts.join("/")
    path.end_with?(".rb") ? path : path + ".rb"
  end
end

class LoadError < ScriptError
end

module WrosRuby
  def self.load_feature(name, caller)
    path = resolve(name, caller)
    raise LoadError, "cannot load project feature: #{path}" unless @sources.key?(path)
    return false if @loaded.key?(path)
    @loaded[path] = true
    finished = false
    begin
      evaluate(path, @sources[path])
      finished = true
    ensure
      @loaded.delete(path) unless finished
    end
    true
  end
end
