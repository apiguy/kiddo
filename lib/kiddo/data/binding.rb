require 'kiddo/data/mutable_string_value_converter'

module Kiddo
	module Data
		class Binding < System::Windows::Data::Binding
			def initialize(name)
				self.converter = MutableStringValueConverter.new
				super name
			end
		end
	end
end