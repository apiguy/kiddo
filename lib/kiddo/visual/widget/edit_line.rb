
module Kiddo::Visual
	class EditLine < System::Windows::Controls::TextBox
		def initialize(content=nil)
			self.text = content if content
		end
	end
end