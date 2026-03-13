
module Kiddo
	module Data
		class MutableStringValueConverter
			include System::Windows::Data::IValueConverter
			
			def convert(value, target_type, parameter, culture)
				if value.class.to_clr_type == IronRuby.Builtins.MutableString
					value.to_clr_string
				else
					value
				end
			end
			
			def convert_back(value, target_type, parameter, culture)
				if value.class == System::String
					value.to_s
				else
					value
				end
			end
			
		end
	end
end