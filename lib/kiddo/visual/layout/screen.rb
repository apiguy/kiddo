

module Kiddo
	module Visual
		class Screen < System::Windows::Controls::Grid
			
			def initialize(options={})
				
				if options[:margin]
					self.margin = System::Windows::Thickness.new options[:margin]
				else
					self.margin = System::Windows::Thickness.new DEFAULT_MARGIN
				end
			
			end
		
		end
	end
end