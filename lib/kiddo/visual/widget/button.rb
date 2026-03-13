
module Kiddo::Visual
	class Button < System::Windows::Controls::Button
		def initialize(content=nil)
			self.content = content if content
		end
	end
end