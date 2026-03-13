
Symbol.send :define_method, "mapped_instance" do
	@mapped_instance ||= App.instance.locate self.to_s
end

Symbol.send :define_method, "method_missing" do |method_name, *args|
	if mapped_instance
		if EventMapper.map.has_key? method_name.to_sym
			Hash[
				:instance => mapped_instance, 
				:method   => EventMapper.map[method_name.to_sym]
			]
		else
			mapped_instance.send method_name, *args
		end
	end
end