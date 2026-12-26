module ActiveSupport
  class TimeWithZone
    def to_json(options = {})
      self.utc.strftime('%Y-%m-%d %H:%M:%S').to_json
    end
  end
end
