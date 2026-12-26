# JSON, do kterého lze vložit surový JavaScript (JsonLiteral). Vlastní serializace místo zásahu do vnitřností
# ActiveSupport enkodéru (ten se mezi verzemi Rails mění).
class Netzke::Core::JsonLiteral < String
  # Jako `value.to_json`, jen JsonLiteral se vloží beze změny (bez uvozovek).
  def self.generate(value)
    case value
    when self then value.to_s
    when String, Numeric, NilClass, TrueClass, FalseClass then ActiveSupport::JSON.encode(value)
    when Hash then "{#{value.map { |k, v| "#{ActiveSupport::JSON.encode(k.to_s)}:#{generate(v)}" }.join(',')}}"
    when Array then "[#{value.map { |v| generate(v) }.join(',')}]"
    else generate(value.as_json)
    end
  end

  def as_json(options = nil) self end #:nodoc:
  def to_json(options = nil) self end #:nodoc:
end
